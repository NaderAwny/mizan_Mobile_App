import 'package:mizan/domain/model/raas/team_overview.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// إعدادات RaaS المحلية: وضع الفريق وحدود الطيار الآلي، النطق للمستعجل،
/// الأيقونة العائمة، وطابور التنبيهات اللي هتتنطق عند الرجوع للتطبيق.
/// (الباك إند لسه معندوش endpoint للإعدادات دي — محلية لحد ما يتوفر.)
class RaasSettingsService {
  final SharedPreferences _prefs;

  RaasSettingsService(this._prefs);

  static const String _kMode = 'raas_team_mode';
  static const String _kMaxPerAction = 'raas_autopilot_max_per_action';
  static const String _kMaxPerDay = 'raas_autopilot_max_per_day';
  static const String _kConfirmAbove = 'raas_autopilot_confirm_above';
  static const String _kSpokenUrgent = 'raas_spoken_urgent_enabled';
  static const String _kHideAmounts = 'raas_spoken_hide_amounts';
  static const String _kFloating = 'raas_floating_icon_enabled';
  static const String _kSpeakReplies = 'raas_speak_replies';
  static const String _kOnboardingSeen = 'raas_onboarding_seen_v1';
  static const String kPendingSpoken = 'raas_pending_spoken_queue';

  TeamMode get mode => TeamMode.fromString(_prefs.getString(_kMode));

  Future<void> setMode(TeamMode mode) =>
      _prefs.setString(_kMode, mode.name);

  AutopilotLimits get limits => AutopilotLimits(
        maxPerAction: _prefs.getDouble(_kMaxPerAction) ?? 1000,
        maxPerDay: _prefs.getDouble(_kMaxPerDay) ?? 5000,
        confirmAboveLimit: _prefs.getBool(_kConfirmAbove) ?? true,
      );

  Future<void> setLimits(AutopilotLimits limits) async {
    await _prefs.setDouble(_kMaxPerAction, limits.maxPerAction);
    await _prefs.setDouble(_kMaxPerDay, limits.maxPerDay);
    await _prefs.setBool(_kConfirmAbove, limits.confirmAboveLimit);
  }

  /// نطق التنبيهات المستعجلة — opt-in، مقفول افتراضياً.
  bool get spokenUrgentEnabled => _prefs.getBool(_kSpokenUrgent) ?? false;
  Future<void> setSpokenUrgentEnabled(bool v) =>
      _prefs.setBool(_kSpokenUrgent, v);

  /// إخفاء المبالغ من النطق — مفعّل افتراضياً للخصوصية.
  bool get hideAmounts => _prefs.getBool(_kHideAmounts) ?? true;
  Future<void> setHideAmounts(bool v) => _prefs.setBool(_kHideAmounts, v);

  bool get floatingIconEnabled => _prefs.getBool(_kFloating) ?? false;
  Future<void> setFloatingIconEnabled(bool v) =>
      _prefs.setBool(_kFloating, v);

  /// تعريف RaaS أول تشغيل اتشاف/اتخطى — يظهر مرة واحدة بس.
  bool get raasOnboardingSeen => _prefs.getBool(_kOnboardingSeen) ?? false;
  Future<void> setRaasOnboardingSeen() =>
      _prefs.setBool(_kOnboardingSeen, true);

  bool get speakReplies => _prefs.getBool(_kSpeakReplies) ?? false;
  Future<void> setSpeakReplies(bool v) => _prefs.setBool(_kSpeakReplies, v);

  /// تنبيهات وصلت والتطبيق في الخلفية: أندرويد بيمنع النطق الموثوق من
  /// الخلفية، فبنخزنها وتتنطق أول ما صاحب المحل يرجع للتطبيق.
  Future<void> queuePendingSpoken(String text) async {
    final List<String> queue = _prefs.getStringList(kPendingSpoken) ?? <String>[];
    queue.add(text);
    // آخر ٥ بس عشان ما نرميش خطبة على المستخدم عند الرجوع.
    await _prefs.setStringList(
      kPendingSpoken,
      queue.length > 5 ? queue.sublist(queue.length - 5) : queue,
    );
  }

  Future<List<String>> takePendingSpoken() async {
    final List<String> queue =
        _prefs.getStringList(kPendingSpoken) ?? <String>[];
    await _prefs.remove(kPendingSpoken);
    return queue;
  }
}
