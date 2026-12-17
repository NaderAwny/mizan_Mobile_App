import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// تفضيل وضع الإرسال المحلي — اليدوي المجاني هو الافتراضي.
/// اختيار "تلقائي" هنا تفضيل بس، وما بيفعّلش أي إرسال من السيرفر؛
/// التفعيل الفعلي قرار الباك إند (GET /api/reminders/settings).
@lazySingleton
class ReminderSettingsLocalDataSource {
  static const String _modeKey = 'reminder_send_mode';

  final SharedPreferences _prefs;

  ReminderSettingsLocalDataSource(this._prefs);

  String getMode() => _prefs.getString(_modeKey) ?? 'manual';

  Future<void> setMode(String mode) async {
    await _prefs.setString(_modeKey, mode);
  }
}
