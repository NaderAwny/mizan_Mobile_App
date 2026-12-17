import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/app/services/notification_service.dart';
import 'package:mizan/app/services/payment_notification_parser.dart';
import 'package:mizan/data/local/imported_payment_local_queue.dart';
import 'package:mizan/data/local/token_local_data_source.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/use_case/imported_payment/submit_imported_payment_use_case.dart';

/// جسر التقاط إشعارات المحافظ/البنوك من Android NotificationListener.
///
/// الخصوصية: الـ Listener في Kotlin بيفلتر باسم الحزمة قبل ما يقرأ
/// أي نص، وبيبعت هنا العنوان/النص في الذاكرة فقط. الـ Parser بيستخرج
/// الحقول المالية على الجهاز، والنص الخام لا يتحفظ ولا يترفع أبداً.
/// اللي بيتحفظ محلياً عند الحاجة هو الحقول المستخرجة بس (قائمة انتظار).
class PaymentCaptureService {
  static const MethodChannel _channel = MethodChannel(
    'mizan/payment_capture',
  );

  final PaymentNotificationParser _parser;
  final ImportedPaymentLocalQueue _localQueue;
  final TokenLocalDataSource _tokenLocalDataSource;
  final SubmitImportedPaymentUseCase _submitUseCase;

  bool _initialized = false;

  PaymentCaptureService(
    this._localQueue,
    this._tokenLocalDataSource,
    this._submitUseCase, {
    PaymentNotificationParser parser = const PaymentNotificationParser(),
  }) : _parser = parser;

  /// هل صلاحية "الوصول للإشعارات" مفعّلة لميزان؟ (Android فقط)
  Future<bool> isListenerEnabled() async {
    try {
      return await _channel.invokeMethod<bool>('isListenerEnabled') ?? false;
    } on MissingPluginException {
      return false; // iOS / منصة غير مدعومة
    } catch (_) {
      return false;
    }
  }

  /// فتح شاشة إعدادات "الوصول للإشعارات" في النظام.
  Future<void> openListenerSettings() async {
    try {
      await _channel.invokeMethod<void>('openListenerSettings');
    } on MissingPluginException {
      // منصة غير مدعومة — الشاشة بتوضح ده للمستخدم
    } catch (_) {}
  }

  /// بدء الاستماع + استهلاك أي إشعارات/نص مشارك وصلوا قبل ما
  /// محرك Flutter يجهز + رفع قائمة الانتظار المحلية.
  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    _channel.setMethodCallHandler((MethodCall call) async {
      switch (call.method) {
        case 'onPaymentNotification':
          await _handleNativeNotification(call.arguments);
          break;
        case 'onSharedText':
          await _handleSharedText(call.arguments);
          break;
        case 'openImportedPayments':
          await flushLocalQueue();
          _openInbox();
          break;
      }
      return null;
    });

    await _consumePendingNative();
    await flushLocalQueue();
  }

  Future<void> _consumePendingNative() async {
    try {
      final List<dynamic>? pending = await _channel
          .invokeListMethod<dynamic>('consumePendingNotifications');
      if (pending != null) {
        for (final dynamic item in pending) {
          await _handleNativeNotification(item);
        }
      }
      final String? sharedText = await _channel.invokeMethod<String>(
        'consumeSharedText',
      );
      if (sharedText != null && sharedText.isNotEmpty) {
        await _handleSharedText(sharedText);
      }
    } on MissingPluginException {
      // iOS: مفيش قراءة إشعارات تطبيقات تانية أصلاً
    } catch (e) {
      debugPrint('Payment capture consume error: $e');
    }
  }

  Future<void> _handleNativeNotification(dynamic arguments) async {
    if (arguments is! Map) return;
    final Map<dynamic, dynamic> map = arguments;
    final String provider = map['provider'] as String? ?? '';
    final String title = map['title'] as String? ?? '';
    final String body = map['body'] as String? ?? '';
    final int? postedAtMs = (map['postedAt'] as num?)?.toInt();

    final ParsedImportedPayment? parsed = _parser.parse(
      title: title,
      body: body,
      providerHint: provider.isEmpty ? null : provider,
      occurredAt: postedAtMs == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(postedAtMs),
    );
    // النص الخام بيخلص عمره هنا — ما اتحفظش في أي مكان
    if (parsed == null) return;
    await _submitOrQueue(parsed, notify: true);
  }

  /// نص تحويل مشارك من تطبيق تاني (Share) — المزود بيُستنتج من النص،
  /// ولو مش واضح الـ Parser بيرفض بدل التخمين.
  Future<void> _handleSharedText(dynamic arguments) async {
    final String text = arguments is String ? arguments : '';
    if (text.isEmpty) return;
    final ParsedImportedPayment? parsed = _parser.parse(
      title: '',
      body: text,
    );
    if (parsed == null) return;
    await _submitOrQueue(parsed, notify: true);
  }

  Future<void> _submitOrQueue(
    ParsedImportedPayment payment, {
    bool notify = false,
  }) async {
    final bool submitted = await _trySubmit(payment);
    if (!submitted) {
      await _localQueue.enqueue(payment);
    }
    if (notify) {
      await _notifyNewPayment(payment);
    }
  }

  Future<bool> _trySubmit(ParsedImportedPayment payment) async {
    try {
      if (!await _tokenLocalDataSource.hasValidSession()) return false;
      final Either<Failure, void> result = await _submitUseCase.execute(
        payment,
      );
      return result.isRight();
    } catch (_) {
      return false;
    }
  }

  /// رفع العمليات المستخرجة المنتظرة (بعد رجوع النت أو تسجيل الدخول).
  /// اللي يفشل يفضل في القائمة للمحاولة الجاية.
  Future<void> flushLocalQueue() async {
    final List<ParsedImportedPayment> pending = _localQueue.readAll();
    if (pending.isEmpty) return;
    final List<ParsedImportedPayment> remaining = <ParsedImportedPayment>[];
    for (final ParsedImportedPayment payment in pending) {
      if (!await _trySubmit(payment)) {
        remaining.add(payment);
      }
    }
    await _localQueue.replaceAll(remaining);
  }

  void _openInbox() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!await _tokenLocalDataSource.hasValidSession()) return;
      unawaited(AppRouter.router.push(Routes.importedPaymentsRoute));
    });
  }

  Future<void> _notifyNewPayment(ParsedImportedPayment payment) async {
    try {
      if (!getIt.isRegistered<NotificationService>()) return;
      await getIt<NotificationService>().showImportedPaymentNotification(
        amount: payment.amount,
        provider: payment.provider,
        senderName: payment.senderName,
        direction: payment.direction,
      );
    } catch (e) {
      debugPrint('Imported payment notification error: $e');
    }
  }
}
