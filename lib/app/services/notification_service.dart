import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/services/app_badge_service.dart';
import 'package:mizan/app/services/assistant_tts_service.dart';
import 'package:mizan/app/services/notification_text_builder.dart';
import 'package:mizan/presentation/assistant/ux/voice_loop_policy.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mizan/app/utils/app_logger.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/data/local/token_local_data_source.dart';
import 'package:mizan/domain/use_case/notification/register_device_use_case.dart';
import 'package:mizan/domain/use_case/notification/unregister_device_use_case.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_cubit.dart';
import 'package:mizan/app/router/routes.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  // تحديث الـ badge في الخلفية عند وصول إشعار جديد
  try {
    await AppBadgeService.incrementBadge();
  } catch (_) {}

  // عرض الإشعار بالوقت الحالي عند وصوله والهاتف مغلق أو التطبيق في الخلفية
  try {
    // نص الباك إند بيعدي كما هو؛ البديل المحلي بس لو ما وصلش نص.
    final ({String title, String body}) text =
        NotificationTextBuilder.resolveBackendText(
          title:
              message.notification?.title ??
              message.data['title'] as String?,
          body: message.notification?.body ?? message.data['body'] as String?,
        );
    final String title = text.title;
    final String body = text.body;

    if (title.isNotEmpty || body.isNotEmpty) {
      final FlutterLocalNotificationsPlugin localNotifications =
          FlutterLocalNotificationsPlugin();

      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const InitializationSettings initSettings = InitializationSettings(
        android: androidSettings,
      );
      await localNotifications.initialize(initSettings);

      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        NotificationService.channelId,
        NotificationService.channelName,
        description: NotificationService.channelDescription,
        importance: Importance.max,
        playSound: true,
        enableVibration: true,
      );

      await localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(channel);

      final int now = DateTime.now().millisecondsSinceEpoch;

      final AndroidNotificationDetails androidDetails =
          NotificationService.createAndroidDetails(when: now);

      final NotificationDetails notificationDetails = NotificationDetails(
        android: androidDetails,
      );

      final int notificationId = (message.messageId ?? now.toString()).hashCode;

      // إشعار ناطق: النطق من FCM background isolate غير موثوق
      // (المحرك ممكن ما يكونش مسجل أو الصوت يتأخر/يتكرر)، فبنخزّن
      // النص المنطوق وننطقه أول ما المستخدم يرجع للتطبيق.
      await _queueSpokenNotificationIfNeeded(message, title, body);

      await localNotifications.show(
        notificationId,
        title,
        body,
        notificationDetails,
        payload: message.data['screen'] as String? ?? 'notifications',
      );

      // النظام ممكن يعرض نسخته الخاصة من إشعار FCM (بوقت غلط). نشيل أي نسخة
      // بنفس العنوان والنص ومش بتاعتنا، ونسيب النسخة المحلية بوقت الموبايل.
      final AndroidFlutterLocalNotificationsPlugin? androidPlugin =
          localNotifications
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >();
      for (final int delayMs in <int>[0, 400, 1200]) {
        if (delayMs > 0) {
          await Future<void>.delayed(Duration(milliseconds: delayMs));
        }
        final List<ActiveNotification> active =
            await androidPlugin?.getActiveNotifications() ??
            <ActiveNotification>[];
        for (final ActiveNotification n in active) {
          if (n.id != notificationId && n.title == title && n.body == body) {
            await localNotifications.cancel(n.id ?? 0, tag: n.tag);
          }
        }
      }
    }
  } catch (e) {
    debugPrint('Background notification display error: $e');
  }
}

/// تخزين نص الإشعار الناطق لو الإعداد مفعّل والإشعار مهم.
/// بيشتغل في الـ background isolate، فبيستخدم SharedPreferences مباشرة.
Future<void> _queueSpokenNotificationIfNeeded(
  RemoteMessage message,
  String title,
  String body,
) async {
  try {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final bool enabled =
        prefs.getBool(AssistantTtsServiceImpl.keySpokenNotifications) ??
        false;
    if (!enabled) return;
    if (!VoiceLoopPolicy.isImportantNotification(
      data: message.data,
      title: title,
      body: body,
    )) {
      return;
    }
    final bool hideAmounts =
        prefs.getBool(AssistantTtsServiceImpl.keyHideAmounts) ?? true;
    final String spokenText = VoiceLoopPolicy.buildSpokenNotificationText(
      title: title,
      body: body,
      hideAmounts: hideAmounts,
    );
    await prefs.setString(
      AssistantTtsServiceImpl.keyPendingSpokenNotification,
      spokenText,
    );
    await prefs.setInt(
      AssistantTtsServiceImpl.keyPendingSpokenNotificationAt,
      DateTime.now().millisecondsSinceEpoch,
    );
  } catch (e) {
    debugPrint('Queue spoken notification error: $e');
  }
}

@lazySingleton
class NotificationService {
  final TokenLocalDataSource _tokenLocalDataSource;
  final RegisterDeviceUseCase _registerDeviceUseCase;
  final UnregisterDeviceUseCase _unregisterDeviceUseCase;

  NotificationService(
    this._tokenLocalDataSource,
    this._registerDeviceUseCase,
    this._unregisterDeviceUseCase,
  );

  static const String channelId = 'mizan_reminders';
  static const String channelName = 'تذكيرات ميزان';
  static const String channelDescription =
      'تنبيهات الأقساط والتحويلات اللي محتاجة متابعتك';

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  StreamSubscription<String>? _tokenRefreshSubscription;
  StreamSubscription<RemoteMessage>? _foregroundMessageSubscription;
  StreamSubscription<RemoteMessage>? _messageOpenedAppSubscription;

  String? _cachedToken;

  Future<void> initialize() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      channelId,
      channelName,
      description: channelDescription,
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    await _fcm.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    _foregroundMessageSubscription = FirebaseMessaging.onMessage.listen(
      _handleForegroundMessage,
    );

    _messageOpenedAppSubscription = FirebaseMessaging.onMessageOpenedApp.listen(
      _handleNotificationTap,
    );

    final RemoteMessage? initialMessage = await _fcm.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationTap(initialMessage);
    } else {
      final NotificationAppLaunchDetails? launchDetails =
          await _localNotifications.getNotificationAppLaunchDetails();
      if (launchDetails != null && launchDetails.didNotificationLaunchApp) {
        _navigateToNotificationsScreen();
      }
    }

    _tokenRefreshSubscription = _fcm.onTokenRefresh.listen((
      String newToken,
    ) async {
      _cachedToken = newToken;
      if (kDebugMode) {
        debugPrint('FCM Token Refreshed: $newToken');
      }
      final bool isAuthenticated = await _tokenLocalDataSource
          .hasValidSession();
      if (isAuthenticated) {
        await _registerDeviceUseCase.execute(
          RegisterDeviceInput(token: newToken, platform: 'Android'),
        );
      }
    });
  }

  static AndroidNotificationDetails createAndroidDetails({int? when}) {
    return AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      icon: '@mipmap/ic_launcher',
      showWhen: true,
      when: when ?? DateTime.now().millisecondsSinceEpoch,
    );
  }

  void _onNotificationTapped(NotificationResponse response) {
    if (response.payload == 'importedPayments') {
      _navigateToImportedPaymentsScreen();
      return;
    }
    _navigateToNotificationsScreen();
  }

  void _navigateToImportedPaymentsScreen() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final bool isAuthenticated = await _tokenLocalDataSource
          .hasValidSession();
      if (!isAuthenticated) return;
      unawaited(AppRouter.router.push(Routes.importedPaymentsRoute));
    });
  }

  /// إشعار محلي بعملية مالية ملتقطة جديدة في انتظار التأكيد.
  /// المبلغ/الاسم بيظهروا هنا بس لأن التطبيق شغال والمستخدم
  /// فعّل الالتقاط بنفسه؛ إشعار الخلفية في Kotlin من غير تفاصيل.
  Future<void> showImportedPaymentNotification({
    required double amount,
    required String provider,
    String? senderName,
    String direction = 'Incoming',
  }) async {
    final ({String title, String body}) text =
        NotificationTextBuilder.importedPayment(
          amount: amount,
          provider: provider,
          senderName: senderName,
          direction: direction,
        );
    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch.hashCode,
      text.title,
      text.body,
      NotificationDetails(android: createAndroidDetails()),
      payload: 'importedPayments',
    );
  }

  void _handleNotificationTap(RemoteMessage message) {
    _navigateToNotificationsScreen();
  }

  void _navigateToNotificationsScreen() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final bool isAuthenticated = await _tokenLocalDataSource
          .hasValidSession();
      if (!isAuthenticated) return;
      unawaited(AppRouter.router.push(Routes.notificationsRoute));
    });
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    final RemoteNotification? notification = message.notification;
    // نص الباك إند بيعدي كما هو؛ البديل المحلي بس لو ما وصلش نص.
    final ({String title, String body}) text =
        NotificationTextBuilder.resolveBackendText(
          title: notification?.title ?? message.data['title'] as String?,
          body: notification?.body ?? message.data['body'] as String?,
        );
    final String title = text.title;
    final String body = text.body;

    final NotificationDetails notificationDetails = NotificationDetails(
      android: createAndroidDetails(),
    );

    final int notificationId =
        (message.messageId ?? DateTime.now().millisecondsSinceEpoch.toString())
            .hashCode;

    await _localNotifications.show(
      notificationId,
      title,
      body,
      notificationDetails,
      payload: message.data['screen'] as String? ?? 'notifications',
    );

    // تحديث عدد الإشعارات والـ badge فوراً عند وصول إشعار جديد (foreground)
    _refreshNotificationCount();

    // إشعار ناطق فوري والتطبيق مفتوح (لو مفعّل والإشعار مهم)
    unawaited(_speakNotificationIfNeeded(message, title, body));
  }

  Future<void> _speakNotificationIfNeeded(
    RemoteMessage message,
    String title,
    String body,
  ) async {
    try {
      if (!getIt.isRegistered<AssistantTtsService>()) return;
      final AssistantTtsService tts = getIt<AssistantTtsService>();
      if (!await tts.isSpokenNotificationsEnabled()) return;
      if (!VoiceLoopPolicy.isImportantNotification(
        data: message.data,
        title: title,
        body: body,
      )) {
        return;
      }
      final bool hideAmounts =
          await tts.isHideAmountsInSpokenNotifications();
      await tts.speak(
        VoiceLoopPolicy.buildSpokenNotificationText(
          title: title,
          body: body,
          hideAmounts: hideAmounts,
        ),
      );
    } catch (e) {
      AppLogger.e('Spoken notification error', error: e);
    }
  }

  /// نطق إشعار مهم وصل والتطبيق في الخلفية، عند الرجوع للتطبيق.
  /// بنتجاهل النص لو عدى عليه أكتر من 10 دقايق عشان ما يبقاش قديم.
  Future<void> speakPendingNotificationIfAny() async {
    try {
      if (!getIt.isRegistered<AssistantTtsService>()) return;
      final AssistantTtsService tts = getIt<AssistantTtsService>();
      if (!await tts.isSpokenNotificationsEnabled()) return;

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final String? spokenText = prefs.getString(
        AssistantTtsServiceImpl.keyPendingSpokenNotification,
      );
      final int? queuedAt = prefs.getInt(
        AssistantTtsServiceImpl.keyPendingSpokenNotificationAt,
      );
      await prefs.remove(
        AssistantTtsServiceImpl.keyPendingSpokenNotification,
      );
      await prefs.remove(
        AssistantTtsServiceImpl.keyPendingSpokenNotificationAt,
      );
      if (spokenText == null || spokenText.isEmpty || queuedAt == null) {
        return;
      }
      final int ageMs =
          DateTime.now().millisecondsSinceEpoch - queuedAt;
      if (ageMs > const Duration(minutes: 10).inMilliseconds) return;
      await tts.speak(spokenText);
    } catch (e) {
      AppLogger.e('Pending spoken notification error', error: e);
    }
  }

  /// يُحدّث عدد الإشعارات غير المقروءة في الـ cubit والـ badge الخارجي
  void _refreshNotificationCount() {
    try {
      if (getIt.isRegistered<NotificationsCubit>()) {
        getIt<NotificationsCubit>().fetchUnreadCount();
      }
    } catch (e) {
      AppLogger.e('Failed to refresh notification count', error: e);
    }
  }

  /// يُستدعى عند العودة للتطبيق (resume) لإعادة مزامنة العدد
  /// ونطق أي إشعار مهم وصل في الخلفية.
  Future<void> refreshOnAppResume() async {
    _refreshNotificationCount();
    await speakPendingNotificationIfAny();
  }

  /// Registers device token ONLY if authenticated.
  Future<void> registerDeviceToken() async {
    final bool isAuthenticated = await _tokenLocalDataSource.hasValidSession();
    if (!isAuthenticated) return;

    try {
      final NotificationSettings settings = await _fcm.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional) {
        final String? token = await _fcm.getToken();
        if (token != null) {
          _cachedToken = token;
          if (kDebugMode) {
            if (kDebugMode) debugPrint('FCM Token: $token');
          }
          await _registerDeviceUseCase.execute(
            RegisterDeviceInput(token: token, platform: 'Android'),
          );
        }
      }
    } catch (e) {
      AppLogger.e('Failed to register device token', error: e);
    }
  }

  /// Returns the current FCM token (cached or fetched)
  Future<String?> getDeviceToken() async {
    if (_cachedToken != null) return _cachedToken;
    try {
      _cachedToken = await _fcm.getToken();
      return _cachedToken;
    } catch (_) {
      return null;
    }
  }

  /// Unregisters the token from backend
  Future<void> unregisterDeviceToken() async {
    try {
      final String? token = await getDeviceToken();
      if (token != null && token.isNotEmpty) {
        await _unregisterDeviceUseCase.execute(token);
      }
    } catch (e) {
      AppLogger.e('Failed to unregister device token', error: e);
    }
  }

  /// Deletes local FCM token
  Future<void> deleteLocalDeviceToken() async {
    try {
      await _fcm.deleteToken();
      _cachedToken = null;
    } catch (e) {
      AppLogger.e('Failed to delete local FCM token', error: e);
    }
  }

  void dispose() {
    _tokenRefreshSubscription?.cancel();
    _foregroundMessageSubscription?.cancel();
    _messageOpenedAppSubscription?.cancel();
  }
}
