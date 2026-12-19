import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/app/services/raas_settings_service.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/mizan_palette.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';

class _OnboardingPage {
  final IconData icon;
  final String title;
  final String body;

  const _OnboardingPage(this.icon, this.title, this.body);
}

const List<_OnboardingPage> _pages = <_OnboardingPage>[
  _OnboardingPage(
    Icons.groups_rounded,
    AppStrings.raasOnbTeamTitle,
    AppStrings.raasOnbTeamBody,
  ),
  _OnboardingPage(
    Icons.bubble_chart_rounded,
    AppStrings.raasOnbFloatingTitle,
    AppStrings.raasOnbFloatingBody,
  ),
  _OnboardingPage(
    Icons.document_scanner_rounded,
    AppStrings.raasOnbLedgerTitle,
    AppStrings.raasOnbLedgerBody,
  ),
  _OnboardingPage(
    Icons.send_rounded,
    AppStrings.raasOnbTelegramTitle,
    AppStrings.raasOnbTelegramBody,
  ),
  _OnboardingPage(
    Icons.record_voice_over_rounded,
    AppStrings.raasOnbVoiceTitle,
    AppStrings.raasOnbVoiceBody,
  ),
];

/// تعريف RaaS أول تشغيل بعد تسجيل الدخول: خمس شاشات بسيطة قابلة
/// للتخطي، بتظهر مرة واحدة وبتتحفظ حالتها، وينفع تتعاد من الإعدادات.
class RaasOnboardingView extends StatefulWidget {
  const RaasOnboardingView({super.key});

  @override
  State<RaasOnboardingView> createState() => _RaasOnboardingViewState();
}

class _RaasOnboardingViewState extends State<RaasOnboardingView> {
  final PageController _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (getIt.isRegistered<RaasSettingsService>()) {
      await getIt<RaasSettingsService>().setRaasOnboardingSeen();
    }
    if (!mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.homeRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Scaffold(
      backgroundColor: p.background,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: _finish,
                child: Text(
                  AppStrings.raasOnboardingSkip,
                  style: getSemiBoldStyle(
                    color: p.primary,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (int i) => setState(() => _index = i),
                itemBuilder: (BuildContext context, int i) {
                  final _OnboardingPage page = _pages[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: p.primaryContainer,
                            shape: BoxShape.circle,
                            border: Border.all(color: p.border),
                          ),
                          child: Icon(page.icon, size: 56, color: p.primary),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: getBoldStyle(
                            color: p.textPrimary,
                            fontSize: FontSize.s22,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          page.body,
                          textAlign: TextAlign.center,
                          style: getRegularStyle(
                            color: p.textSecondary,
                            fontSize: FontSize.s16,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                for (int i = 0; i < _pages.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: i == _index ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _index ? p.primary : p.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isLast
                      ? _finish
                      : () => _controller.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                          ),
                  child: Text(
                    _isLast
                        ? AppStrings.raasOnboardingStart
                        : AppStrings.raasOnboardingNext,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
