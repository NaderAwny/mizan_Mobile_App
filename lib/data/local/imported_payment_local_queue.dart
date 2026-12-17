import 'dart:convert';

import 'package:mizan/app/services/payment_notification_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// قائمة انتظار محلية للعمليات المستخرجة اللي ما اترفعتش بعد
/// (أوفلاين أو مش مسجل دخول). بيتحفظ فيها الحقول المستخرجة فقط،
/// نص الإشعار الخام لا يتحفظ أبداً.
class ImportedPaymentLocalQueue {
  static const String _key = 'imported_payments_pending_upload';
  static const int _maxItems = 100;

  final SharedPreferences _prefs;

  ImportedPaymentLocalQueue(this._prefs);

  List<ParsedImportedPayment> readAll() {
    final String? raw = _prefs.getString(_key);
    if (raw == null || raw.isEmpty) return <ParsedImportedPayment>[];
    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(ParsedImportedPayment.fromJson)
          .toList();
    } catch (_) {
      return <ParsedImportedPayment>[];
    }
  }

  Future<void> enqueue(ParsedImportedPayment payment) async {
    final List<ParsedImportedPayment> items = readAll();
    // منع تكرار نفس العملية لو الإشعار اتكرر قبل الرفع
    final bool duplicate = items.any(
      (ParsedImportedPayment i) =>
          i.externalReference != null &&
          i.externalReference == payment.externalReference,
    );
    if (duplicate) return;
    items.add(payment);
    final List<ParsedImportedPayment> trimmed = items.length > _maxItems
        ? items.sublist(items.length - _maxItems)
        : items;
    await _save(trimmed);
  }

  Future<void> replaceAll(List<ParsedImportedPayment> items) async {
    await _save(items);
  }

  Future<void> _save(List<ParsedImportedPayment> items) async {
    await _prefs.setString(
      _key,
      jsonEncode(
        items.map((ParsedImportedPayment i) => i.toJson()).toList(),
      ),
    );
  }
}
