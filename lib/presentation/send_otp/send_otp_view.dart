import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/send_otp/cubit/send_otp_cubit/send_otp_cubit.dart';
import 'package:mizan/presentation/send_otp/cubit/send_otp_state.dart';
import 'package:mizan/presentation/send_otp/widgets/countdown_timer_widget.dart';
import 'package:mizan/presentation/send_otp/widgets/send_otp_header_section.dart';
import 'package:mizan/presentation/send_otp/widgets/send_otp_important_notice_card.dart';
import 'package:mizan/presentation/send_otp/widgets/mizan_email_field.dart';
import 'package:mizan/presentation/send_otp/widgets/send_button.dart';

// ─────────────────────────────────────────────────────────────────────────────
// SendOtp — Mizan design system compliant & Figma Node #2131:78
// ─────────────────────────────────────────────────────────────────────────────
class SendOtp extends StatelessWidget {
  final String? initialEmail;
  final bool autoStartTimer;
  final int initialTimerSeconds;

  const SendOtp({
    super.key,
    this.initialEmail,
    this.autoStartTimer = false,
    this.initialTimerSeconds = 120,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SendOtpCubit>(
      create: (_) {
        final SendOtpCubit cubit = getIt<SendOtpCubit>();
        if (initialEmail != null && initialEmail!.isNotEmpty) {
          cubit.setEmail(initialEmail!);
        }
        if (autoStartTimer) {
          cubit.startTimer(initialTimerSeconds);
        }
        return cubit;
      },
      child: _SendOtpScreen(initialEmail: initialEmail),
    );
  }
}

class _SendOtpScreen extends StatefulWidget {
  final String? initialEmail;

  const _SendOtpScreen({this.initialEmail});

  @override
  State<_SendOtpScreen> createState() => _SendOtpScreenState();
}

class _SendOtpScreenState extends State<_SendOtpScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();

    if (widget.initialEmail != null && widget.initialEmail!.isNotEmpty) {
      _emailController.text = widget.initialEmail!;
    }

    _animController = AnimationController(
      vsync: this,
      duration: AppAnimation.otpEntrance,
    );
    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: AppAnimation.easeOut,
    );
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.10), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _animController, curve: AppAnimation.easeOut),
        );
    _animController.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _animController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SendOtpCubit, SendOtpState>(
      listenWhen: (SendOtpState prev, SendOtpState curr) =>
          prev.flowState != curr.flowState ||
          (curr.sendOtpSuccess && !prev.sendOtpSuccess),
      listener: (BuildContext ctx, SendOtpState state) {
        if (state.sendOtpSuccess) {
          // Start 120-second countdown via Cubit
          ctx.read<SendOtpCubit>().startTimer(120);
          FlowDialog.dismiss(ctx);
          WidgetsBinding.instance.addPostFrameCallback((Duration _) {
            if (ctx.mounted) {
              _showSuccessPopDialog(ctx, state.email);
            }
          });
          return;
        }
        FlowDialog.handle(ctx, state.flowState);
      },
      child: _withScaffold(_buildBody(context)),
    );
  }

  Widget _withScaffold(Widget body) {
    return Scaffold(backgroundColor: ColorManager.background, body: body);
  }

  Widget _buildBody(BuildContext context) {
    return SafeArea(
      child: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: AppPadding.p24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: AppSize.s16.h),

                  // ── Header (Back button + Logo) ───────────────────────────
                  const SendOtpHeaderSection(),

                  SizedBox(height: AppSize.s28.h),

                  // ── Title Block ──────────────────────────────────────────
                  Text(
                    AppStrings.loginTitle,
                    style: getExtraBoldStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s24,
                    ),
                  ),
                  SizedBox(height: AppSize.s6.h),
                  Text(
                    AppStrings.sendOtpViewText1,
                    style: getMediumStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s14,
                    ),
                  ),

                  SizedBox(height: AppSize.s28.h),

                  // ── Email Input Field ────────────────────────────────────
                  _buildLabel(AppStrings.contactEmail),
                  SizedBox(height: AppSize.s8.h),
                  // FIX: own BlocBuilder, so showError/showSuccess update while typing
                  BlocBuilder<SendOtpCubit, SendOtpState>(
                    buildWhen: (SendOtpState p, SendOtpState c) =>
                        p.emailTouched != c.emailTouched ||
                        p.isEmailValid != c.isEmailValid,
                    builder: (BuildContext ctx, SendOtpState s) {
                      return MizanEmailField(
                        controller: _emailController,
                        hintText: 'name@example.com',
                        showError: s.emailTouched && !s.isEmailValid,
                        errorText: _emailHint(s),
                        showSuccess: s.emailTouched && s.isEmailValid,
                        onChanged: (String val) {
                          ctx.read<SendOtpCubit>().touchEmail();
                          ctx.read<SendOtpCubit>().setEmail(val);
                        },
                      );
                    },
                  ),

                  SizedBox(height: AppSize.s24.h),

                  // ── Important Notice Card (⚠️ تنبيه مهم) ─────────────────
                  const SendOtpImportantNoticeCard(),

                  SizedBox(height: AppSize.s24.h),

                  // ── Countdown Timer Widget ────────────────────────────────
                  const CountdownTimerWidget(),

                  SizedBox(height: AppSize.s32.h),

                  // ── Send Button ("إرسال الرمز ←") ────────────────────────
                  // FIX: the button reads everything it needs from the Cubit itself
                  SendButton(
                    onPressed: () {
                      FocusScope.of(context).unfocus();
                      context.read<SendOtpCubit>().sendOtp();
                    },
                  ),

                  SizedBox(height: AppSize.s16.h),

                  // ── Return to Registration ("العودة إلى التسجيل") ──────────
                  Center(
                    child: TextButton(
                      onPressed: () {
                        context.popOrGo(Routes.registerRoute);
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppPadding.p16.w,
                          vertical: AppPadding.p8.h,
                        ),
                      ),
                      child: Text(
                        AppStrings.sendOtpViewText2,
                        style: getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: FontSize.s14,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: AppSize.s24.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: getBoldStyle(
        color: ColorManager.textPrimary,
        fontSize: FontSize.s13,
      ),
    );
  }

  String? _emailHint(SendOtpState state) {
    if (!state.emailTouched) return null;
    final String v = _emailController.text.trim();
    if (v.isEmpty) return AppStrings.registerViewText12;
    return AppStrings.sendOtpViewText3;
  }

  void _showSuccessPopDialog(BuildContext context, String email) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogCtx) {
        return Dialog(
          backgroundColor: ColorManager.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: AppPadding.p24.w),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p24.w,
              vertical: AppPadding.p26.h,
            ),
            decoration: BoxDecoration(
              color: ColorManager.surface,
              borderRadius: BorderRadius.circular(AppRadius.r20.r),
              border: Border.all(color: ColorManager.border),
              boxShadow: const <BoxShadow>[
                BoxShadow(
                  color: ColorManager.shadowDark,
                  blurRadius: AppSize.s24,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                // Lottie Success Animation
                SizedBox(
                  width: AppSize.s130.w,
                  height: AppSize.s130.w,
                  child: Lottie.asset(
                    JsonAssets.success,
                    fit: BoxFit.contain,
                    animate: true,
                    errorBuilder:
                        (
                          BuildContext context,
                          Object error,
                          StackTrace? stackTrace,
                        ) {
                          return Container(
                            width: AppSize.s80.r,
                            height: AppSize.s80.r,
                            decoration: const BoxDecoration(
                              color: ColorManager.successBg,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_circle_rounded,
                              color: ColorManager.success,
                              size: AppSize.s54.r,
                            ),
                          );
                        },
                  ),
                ),
                SizedBox(height: AppSize.s12.h),

                // Success Title
                Text(
                  AppStrings.sendOtpViewText4,
                  style: getExtraBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s18,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppSize.s8.h),

                // Email & Notice description
                Text(
                  AppStrings.sendOtpViewText5(
                    email.isNotEmpty ? email : _emailController.text.trim(),
                  ),
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s13,
                    height: AppSize.s1_5,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: AppSize.s24.h),

                // Primary Action Button (Navigate to Auth Verification)
                SizedBox(
                  width: double.infinity,
                  height: AppSize.s48.h,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: ColorManager.primaryGradient,
                      borderRadius: BorderRadius.circular(AppRadius.r14.r),
                      boxShadow: const <BoxShadow>[AppShadows.fabShadow],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(dialogCtx).pop();
                        context.read<SendOtpCubit>().resetSuccess();
                        context.push(
                          Routes.authVerificationRoute,
                          extra: email.isNotEmpty
                              ? email
                              : _emailController.text.trim(),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.transparent,
                        shadowColor: ColorManager.transparent,
                        foregroundColor: ColorManager.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.r14.r),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            AppStrings.sendOtpViewText6,
                            style: getBoldStyle(
                              color: ColorManager.white,
                              fontSize: FontSize.s15,
                            ),
                          ),
                          SizedBox(width: AppSize.s8.w),
                          Icon(
                            Icons.arrow_back_rounded,
                            color: ColorManager.white,
                            size: AppSize.s18.r,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: AppSize.s10.h),

                // Secondary Close Action
                TextButton(
                  onPressed: () {
                    Navigator.of(dialogCtx).pop();
                    context.read<SendOtpCubit>().resetSuccess();
                  },
                  child: Text(
                    AppStrings.sendOtpViewText7,
                    style: getMediumStyle(
                      color: ColorManager.textTertiary,
                      fontSize: FontSize.s14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
