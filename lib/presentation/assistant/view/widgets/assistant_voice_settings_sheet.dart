import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/services/assistant_tts_service.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// إعدادات صوت "يا ميزان": تفعيل النطق وسرعته، والإشعار الناطق وخصوصيته.
/// الإشعار الناطق افتراضياً مقفول ولازم تفعيل صريح من هنا.
/// ─────────────────────────────────────────────────────────────────────────────
Future<void> showAssistantVoiceSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: ColorManager.background,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppSize.s20.r)),
    ),
    builder: (BuildContext context) => const _AssistantVoiceSettingsSheet(),
  );
}

class _AssistantVoiceSettingsSheet extends StatefulWidget {
  const _AssistantVoiceSettingsSheet();

  @override
  State<_AssistantVoiceSettingsSheet> createState() =>
      _AssistantVoiceSettingsSheetState();
}

class _AssistantVoiceSettingsSheetState
    extends State<_AssistantVoiceSettingsSheet> {
  AssistantTtsService? _tts;
  bool _loaded = false;
  bool _ttsEnabled = true;
  double _rate = AssistantTtsServiceImpl.defaultRate;
  bool _spokenNotifications = false;
  bool _hideAmounts = true;
  bool? _arabicAvailable;
  String? _voiceStatus;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!getIt.isRegistered<AssistantTtsService>()) {
      if (mounted) setState(() => _loaded = true);
      return;
    }
    _tts = getIt<AssistantTtsService>();
    final bool arabicAvailable = await _tts!.initialize();
    final List<dynamic> values = await Future.wait<dynamic>(<Future<dynamic>>[
      _tts!.isEnabled(),
      _tts!.speechRate(),
      _tts!.isSpokenNotificationsEnabled(),
      _tts!.isHideAmountsInSpokenNotifications(),
    ]);
    if (!mounted) return;
    setState(() {
      _ttsEnabled = values[0] as bool;
      _rate = values[1] as double;
      _spokenNotifications = values[2] as bool;
      _hideAmounts = values[3] as bool;
      _arabicAvailable = arabicAvailable;
      _voiceStatus = arabicAvailable
          ? 'الصوت العربي جاهز على الجهاز.'
          : (_tts!.lastError ??
                AssistantTtsServiceImpl.noArabicVoiceMessage);
      _loaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(AppPadding.p20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'إعدادات صوت يا ميزان',
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s16,
              ),
            ),
            SizedBox(height: AppSize.s12.h),
            if (!_loaded)
              const Center(child: CircularProgressIndicator())
            else ...<Widget>[
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'ميزان يرد بصوت',
                  style: getMediumStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s14,
                  ),
                ),
                subtitle: Text(
                  'ينطق الردود ويسألك عن الناقص بصوت أثناء المحادثة',
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s12,
                  ),
                ),
                value: _ttsEnabled,
                onChanged: (bool value) async {
                  setState(() => _ttsEnabled = value);
                  await _tts?.setEnabled(value);
                },
              ),
              Row(
                children: <Widget>[
                  Text(
                    'سرعة الكلام',
                    style: getMediumStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s14,
                    ),
                  ),
                  Expanded(
                    child: Slider(
                      value: _rate,
                      min: 0.3,
                      max: 0.8,
                      divisions: 10,
                      onChanged: _ttsEnabled
                          ? (double value) => setState(() => _rate = value)
                          : null,
                      onChangeEnd: (double value) async {
                        await _tts?.setSpeechRate(value);
                        await _tts?.speak('تمام، دي سرعة كلامي.');
                      },
                    ),
                  ),
                ],
              ),
              if (_voiceStatus != null) ...<Widget>[
                Text(
                  _voiceStatus!,
                  style: getRegularStyle(
                    color: _arabicAvailable == true
                        ? ColorManager.textSecondary
                        : ColorManager.error,
                    fontSize: FontSize.s12,
                  ),
                ),
                SizedBox(height: AppSize.s8.h),
              ],
              OutlinedButton.icon(
                onPressed: _ttsEnabled
                    ? () async {
                        final bool spoke = await _tts?.speak(
                              'أهلاً يا نادر، أنا ميزان وصوتي شغال.',
                            ) ??
                            false;
                        if (!mounted) return;
                        setState(() {
                          _arabicAvailable = _tts?.isArabicAvailable;
                          _voiceStatus = spoke
                              ? 'الصوت العربي جاهز على الجهاز.'
                              : (_tts?.lastError ??
                                    AssistantTtsServiceImpl
                                        .noArabicVoiceMessage);
                        });
                      }
                    : null,
                icon: const Icon(Icons.volume_up_outlined),
                label: const Text('جرّب الصوت'),
              ),
              const Divider(),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'إشعار ناطق للتنبيهات المهمة',
                  style: getMediumStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s14,
                  ),
                ),
                subtitle: Text(
                  'ميزان ينطق التنبيهات المهمة بصوت، ولو التطبيق في '
                  'الخلفية بيتنطق أول ما ترجع للتطبيق',
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s12,
                  ),
                ),
                value: _spokenNotifications,
                onChanged: (bool value) async {
                  setState(() => _spokenNotifications = value);
                  await _tts?.setSpokenNotificationsEnabled(value);
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'إخفاء المبالغ من النطق',
                  style: getMediumStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s14,
                  ),
                ),
                subtitle: Text(
                  'عشان مبالغ فلوسك ما تتقالش بصوت عالي قدام حد',
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s12,
                  ),
                ),
                value: _hideAmounts,
                onChanged: _spokenNotifications
                    ? (bool value) async {
                        setState(() => _hideAmounts = value);
                        await _tts?.setHideAmountsInSpokenNotifications(value);
                      }
                    : null,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
