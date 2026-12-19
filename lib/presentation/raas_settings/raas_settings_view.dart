import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/app/services/floating_assistant_service.dart';
import 'package:mizan/app/services/raas_settings_service.dart';
import 'package:mizan/app/services/speech_logic.dart';
import 'package:mizan/app/services/speech_output_service.dart';
import 'package:mizan/app/services/spoken_notification_service.dart';
import 'package:mizan/presentation/resources/mizan_palette.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';

/// إعدادات RaaS: الأيقونة العائمة، النطق للمستعجل، واختبار الصوت.
/// كلها opt-in ومقفولة افتراضياً لحد سماح صريح من صاحب المحل.
class RaasSettingsView extends StatefulWidget {
  const RaasSettingsView({super.key});

  @override
  State<RaasSettingsView> createState() => _RaasSettingsViewState();
}

class _RaasSettingsViewState extends State<RaasSettingsView>
    with WidgetsBindingObserver {
  late final RaasSettingsService _settings;
  late final FloatingAssistantService _floating;
  late final SpeechOutputService _speech;
  late final SpokenNotificationService _spoken;

  bool _floatingRunning = false;
  bool _canOverlay = false;
  String _voiceStatus = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _settings = getIt<RaasSettingsService>();
    _floating = getIt<FloatingAssistantService>();
    _speech = getIt<SpeechOutputService>();
    _spoken = getIt<SpokenNotificationService>();
    _refreshFloating();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // الرجوع من شاشة سماح النظام — حدّث حالة الأيقونة.
    if (state == AppLifecycleState.resumed) _refreshFloating();
  }

  Future<void> _refreshFloating() async {
    final bool running = await _floating.isRunning();
    final bool can = await _floating.canDrawOverlays();
    if (!mounted) return;
    setState(() {
      _floatingRunning = running;
      _canOverlay = can;
    });
  }

  Future<void> _toggleFloating(bool enable) async {
    if (!enable) {
      await _floating.stop();
      await _settings.setFloatingIconEnabled(false);
      await _refreshFloating();
      return;
    }
    if (!await _floating.canDrawOverlays()) {
      // سماح صريح من شاشة النظام أولاً — مفيش تشغيل من غيره.
      await _floating.requestOverlayPermission();
      return;
    }
    final bool started = await _floating.start();
    await _settings.setFloatingIconEnabled(started);
    await _refreshFloating();
  }

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
        backgroundColor: p.background,
        elevation: 0,
        title: Text(
          AppStrings.raasSettingsTitle,
          style: getBoldStyle(
            color: p.textPrimary,
            fontSize: FontSize.s18,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          _SectionTitle(AppStrings.raasFloatingTitle),
          Card(
            color: p.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: p.border),
            ),
            child: Column(
              children: <Widget>[
                SwitchListTile(
                  title: const Text(AppStrings.raasFloatingToggle),
                  subtitle: Text(
                    _floating.isSupported
                        ? (_canOverlay
                            ? AppStrings.raasFloatingHint
                            : AppStrings.raasFloatingNeedsPermission)
                        : AppStrings.raasFloatingAndroidOnly,
                  ),
                  value: _floatingRunning,
                  onChanged: _floating.isSupported ? _toggleFloating : null,
                ),
                if (_floating.isSupported && !_canOverlay)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: OutlinedButton.icon(
                      onPressed: _floating.requestOverlayPermission,
                      icon: const Icon(Icons.open_in_new_rounded),
                      label: const Text(AppStrings.raasFloatingGrant),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(
                    AppStrings.raasFloatingLimits,
                    style: TextStyle(color: p.textTertiary, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _SectionTitle(AppStrings.raasSpokenTitle),
          Card(
            color: p.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: p.border),
            ),
            child: Column(
              children: <Widget>[
                SwitchListTile(
                  title: const Text(AppStrings.raasSpokenToggle),
                  subtitle: const Text(AppStrings.raasSpokenHint),
                  value: _settings.spokenUrgentEnabled,
                  onChanged: (bool v) async {
                    await _settings.setSpokenUrgentEnabled(v);
                    setState(() {});
                  },
                ),
                SwitchListTile(
                  title: const Text(AppStrings.raasHideAmounts),
                  subtitle: const Text(AppStrings.raasHideAmountsHint),
                  value: _settings.hideAmounts,
                  onChanged: (bool v) async {
                    await _settings.setHideAmounts(v);
                    setState(() {});
                  },
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: FilledButton.icon(
                    onPressed: () async {
                      setState(() => _voiceStatus = AppStrings.raasVoiceTesting);
                      final VoiceEngine engine =
                          await _spoken.testSpokenAlert();
                      if (!mounted) return;
                      setState(() {
                        _voiceStatus = switch (engine) {
                          VoiceEngine.device => AppStrings.raasVoiceDeviceOk,
                          VoiceEngine.server => AppStrings.raasVoiceServerOk,
                          VoiceEngine.none => AppStrings.raasVoiceFailed,
                        };
                      });
                    },
                    icon: const Icon(Icons.volume_up_rounded),
                    label: const Text(AppStrings.raasSpokenTest),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _SectionTitle(AppStrings.raasOnboardingReplay),
          Card(
            color: p.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: p.border),
            ),
            child: ListTile(
              leading: Icon(Icons.school_rounded, color: p.primary),
              title: const Text(AppStrings.raasOnboardingReplay),
              subtitle: const Text(AppStrings.raasOnboardingReplayHint),
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: p.textTertiary,
              ),
              onTap: () => context.push(Routes.raasOnboardingRoute),
            ),
          ),
          const SizedBox(height: 18),
          _SectionTitle(AppStrings.raasVoiceTitle),
          Card(
            color: p.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: p.border),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    AppStrings.raasVoiceHint,
                    style: getRegularStyle(
                      color: p.textSecondary,
                      fontSize: FontSize.s14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () async {
                      setState(() => _voiceStatus = AppStrings.raasVoiceTesting);
                      final VoiceEngine engine = await _speech.testVoice();
                      if (!mounted) return;
                      setState(() {
                        _voiceStatus = switch (engine) {
                          VoiceEngine.device => AppStrings.raasVoiceDeviceOk,
                          VoiceEngine.server => AppStrings.raasVoiceServerOk,
                          VoiceEngine.none => AppStrings.raasVoiceFailed,
                        };
                      });
                    },
                    icon: const Icon(Icons.record_voice_over_rounded),
                    label: const Text(AppStrings.raasVoiceTest),
                  ),
                  if (_voiceStatus.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 10),
                    Text(
                      _voiceStatus,
                      style: getMediumStyle(
                        color: p.textPrimary,
                        fontSize: FontSize.s14,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: getBoldStyle(
          color: p.textPrimary,
          fontSize: FontSize.s16,
        ),
      ),
    );
  }
}
