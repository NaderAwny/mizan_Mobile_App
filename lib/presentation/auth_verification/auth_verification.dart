import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/domain/model/auth_session_model/auth_session_model.dart';
import 'package:mizan/presentation/auth_verification/verify_otp_cubit/verify_otp_cubit.dart';
import 'package:mizan/presentation/auth_verification/verify_otp_cubit/verify_otp_state.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/auth_verification/widgets/header_section.dart';
import 'package:mizan/presentation/auth_verification/widgets/important_notice_card.dart';
import 'package:mizan/presentation/auth_verification/widgets/verify_button.dart';

// ─────────────────────────────────────────────────────────────────────────────
// AuthVerification — Mizan design system & Figma Node #3:1001 compliant
// 6 Digits OTP Verification Screen with real-time border animations & timer
// ─────────────────────────────────────────────────────────────────────────────
class AuthVerification extends StatelessWidget {
  final String? initialEmail;
  // True when navigated here from the Registration flow.
  // False (default) when navigated from the Login (SendOtp) flow.
  final bool isFromRegistration;

  const AuthVerification({
    super.key,
    this.initialEmail,
    this.isFromRegistration = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<VerifyOtpCubit>(
      create: (_) => getIt<VerifyOtpCubit>(),
      child: _AuthVerificationScreen(
        initialEmail: initialEmail,
        isFromRegistration: isFromRegistration,
      ),
    );
  }
}

class _AuthVerificationScreen extends StatefulWidget {
  final String? initialEmail;
  final bool isFromRegistration;

  const _AuthVerificationScreen({
    this.initialEmail,
    this.isFromRegistration = false,
  });

  @override
  State<_AuthVerificationScreen> createState() =>
      _AuthVerificationScreenState();
}

class _AuthVerificationScreenState extends State<_AuthVerificationScreen>
    with TickerProviderStateMixin {
  static const int _otpLength = 6;

  // Controllers and FocusNodes for each of the 6 digits
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  // Track validity / state for each box
  // true = digit, false = non-digit (character/letter), null = empty
  late final List<ValueNotifier<bool?>> _boxStatusNotifiers;

  // Screen entrance animations
  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  // Shake animation for non-digit/error feedback
  late final AnimationController _shakeController;
  late final Animation<double> _shakeAnim;

  final ValueNotifier<String?> _inlineErrorNotifier = ValueNotifier<String?>(
    null,
  );
  final ValueNotifier<bool> _isCodeCompleteNotifier = ValueNotifier<bool>(
    false,
  );
  late String _userEmail;

  @override
  void initState() {
    super.initState();
    _userEmail = widget.initialEmail?.trim() ?? '';

    _controllers = List<TextEditingController>.generate(
      _otpLength,
      (_) => TextEditingController(),
    );
    _focusNodes = List<FocusNode>.generate(_otpLength, (_) => FocusNode());
    _boxStatusNotifiers = List<ValueNotifier<bool?>>.generate(
      _otpLength,
      (_) => ValueNotifier<bool?>(null),
    );

    // Screen entrance animation
    _animController = AnimationController(
      vsync: this,
      duration: AppAnimation.screenEntrance,
    );
    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: AppAnimation.easeOut,
    );
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _animController, curve: AppAnimation.easeOut),
        );
    _animController.forward();

    // Shake animation setup
    _shakeController = AnimationController(
      vsync: this,
      duration: AppAnimation.shakeError,
    );
    _shakeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _shakeController, curve: AppAnimation.elasticIn),
    );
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
    for (final TextEditingController c in _controllers) {
      c.dispose();
    }
    for (final FocusNode f in _focusNodes) {
      f.dispose();
    }
    for (final ValueNotifier<bool?> n in _boxStatusNotifiers) {
      n.dispose();
    }
    _inlineErrorNotifier.dispose();
    _isCodeCompleteNotifier.dispose();
    _animController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  String get _currentOtpCode {
    return _controllers.map((TextEditingController c) => c.text).join();
  }

  bool get _isCodeComplete {
    final String code = _currentOtpCode;
    return code.length == _otpLength && RegExp(r'^\d+$').hasMatch(code);
  }

  void _syncCodeComplete() {
    final bool complete = _isCodeComplete;
    if (_isCodeCompleteNotifier.value != complete) {
      _isCodeCompleteNotifier.value = complete;
    }
  }

  void _handleBoxChanged(int index, String value) {
    _inlineErrorNotifier.value = null;

    if (value.isEmpty) {
      _boxStatusNotifiers[index].value = null;
      _syncCodeComplete();
      return;
    }

    // Handle multi-character paste
    if (value.length > 1) {
      _handlePastedCode(value);
      return;
    }

    final String char = value;
    final bool isDigit = RegExp(r'^[0-9]$').hasMatch(char);

    if (isDigit) {
      _boxStatusNotifiers[index].value = true;
      _syncCodeComplete();
      // Move to next field automatically
      if (index < _otpLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
        // If code is completely 6 digits, auto trigger verification
        if (_isCodeComplete) {
          _onVerify();
        }
      }
    } else {
      // Non-digit: character/letter entered -> Turn border RED and trigger shake!
      _boxStatusNotifiers[index].value = false;
      _inlineErrorNotifier.value = AppStrings.authVerificationText1;
      _syncCodeComplete();
      _triggerShake();
    }
  }

  void _handlePastedCode(String pasted) {
    // Clean spaces and take up to 6 characters
    final String clean = pasted.replaceAll(RegExp(r'\s+'), '');
    final List<String> chars = clean.split('');

    bool hadInvalidChar = false;

    for (int i = 0; i < _otpLength; i++) {
      if (i < chars.length) {
        final String char = chars[i];
        _controllers[i].text = char;
        final bool isDigit = RegExp(r'^[0-9]$').hasMatch(char);
        _boxStatusNotifiers[i].value = isDigit;
        if (!isDigit) hadInvalidChar = true;
      } else {
        _controllers[i].clear();
        _boxStatusNotifiers[i].value = null;
      }
    }

    _syncCodeComplete();

    if (hadInvalidChar) {
      _inlineErrorNotifier.value = AppStrings.authVerificationText2;
      _triggerShake();
    } else {
      _inlineErrorNotifier.value = null;
      final int targetIndex = (chars.length < _otpLength)
          ? chars.length
          : _otpLength - 1;
      _focusNodes[targetIndex].requestFocus();

      if (_isCodeComplete) {
        _onVerify();
      }
    }
  }

  void _triggerShake() {
    _shakeController.reset();
    _shakeController.forward();
    HapticFeedback.heavyImpact();
  }

  void _onVerify() {
    FocusScope.of(context).unfocus();
    if (!_isCodeComplete) {
      _inlineErrorNotifier.value = AppStrings.authVerificationText3;
      _triggerShake();
      return;
    }

    if (_userEmail.isEmpty) {
      _inlineErrorNotifier.value = AppStrings.authVerificationText4;
      return;
    }

    context.read<VerifyOtpCubit>().verify(
      email: _userEmail,
      code: _currentOtpCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VerifyOtpCubit, VerifyOtpState>(
      listenWhen: (VerifyOtpState prev, VerifyOtpState curr) =>
          prev.flowState != curr.flowState ||
          (curr.data != null && prev.data == null),
      buildWhen: (VerifyOtpState prev, VerifyOtpState curr) =>
          (prev.flowState is LoadingState) != (curr.flowState is LoadingState),
      listener: (BuildContext ctx, VerifyOtpState state) {
        if (state.data != null) {
          FlowDialog.dismiss(ctx);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (ctx.mounted) {
              _showSuccessPopDialog(ctx, state.data);
            }
          });
          return;
        }
        FlowDialog.handle(ctx, state.flowState);
      },
      builder: (BuildContext ctx, VerifyOtpState state) {
        return _withScaffold(ctx, _buildBody(ctx, state));
      },
    );
  }

  void _handleBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      if (widget.isFromRegistration) {
        Navigator.of(context).pushReplacementNamed(Routes.registerRoute);
      } else {
        Navigator.of(context).pushReplacementNamed(Routes.sendOtpRoute);
      }
    }
  }

  Widget _withScaffold(BuildContext context, Widget body) {
    return PopScope(
      canPop: Navigator.of(context).canPop(),
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        _handleBack(context);
      },
      child: Scaffold(backgroundColor: ColorManager.background, body: body),
    );
  }

  Widget _buildBody(BuildContext context, VerifyOtpState state) {
    return SafeArea(
      child: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: AppPadding.p24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: AppSize.s16.h),

                // ── Header Section (Back button + Logo) ──────────────────────
                HeaderSection(onBack: () => _handleBack(context)),

                SizedBox(height: AppSize.s28.h),

                // ── Title Block ──────────────────────────────────────────────
                Text(
                  AppStrings.verificationCode,
                  style: getExtraBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s24,
                  ),
                ),
                SizedBox(height: AppSize.s6.h),
                Text(
                  AppStrings.authVerificationText5,
                  style: getMediumStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s14,
                  ),
                ),

                SizedBox(height: AppSize.s12.h),

                // ── Email Chip with Edit option ──────────────────────────────
                _buildEmailInfoBadge(),

                SizedBox(height: AppSize.s32.h),

                // ── 6-Digits Animated OTP Input Field ────────────────────────
                Center(
                  child: RepaintBoundary(
                    child: AnimatedBuilder(
                      animation: _shakeAnim,
                      builder: (BuildContext context, Widget? child) {
                        final double offset =
                            (_shakeAnim.value > 0 && _shakeAnim.value < 1)
                            ? (5 *
                                  (1 - _shakeAnim.value) *
                                  (1 - 2 * (_shakeAnim.value * 5 % 2)))
                            : 0.0;
                        return Transform.translate(
                          offset: Offset(offset, 0),
                          child: child,
                        );
                      },
                      child: _buildSixDigitBoxes(),
                    ),
                  ),
                ),

                // ── Real-time Inline Feedback (Green / Red indicator) ────────
                SizedBox(height: AppSize.s10.h),
                AnimatedBuilder(
                  animation: Listenable.merge(<Listenable>[
                    _inlineErrorNotifier,
                    _isCodeCompleteNotifier,
                  ]),
                  builder: (BuildContext context, _) {
                    return _buildInlineStatusFeedback();
                  },
                ),

                SizedBox(height: AppSize.s20.h),

                // ── Important Notice Card (⚠️ تنبيه مهم) ─────────────────────
                const ImportantNoticeCard(),

                SizedBox(height: AppSize.s36.h),

                // ── Primary Action Button ("تأكيد ومتابعة ←") ───────────────────
                ValueListenableBuilder<bool>(
                  valueListenable: _isCodeCompleteNotifier,
                  builder: (BuildContext context, bool isComplete, _) {
                    return VerifyButton(
                      isComplete: isComplete,
                      isLoading: state.flowState is LoadingState,
                      onPressed: _onVerify,
                    );
                  },
                ),

                SizedBox(height: AppSize.s24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailInfoBadge() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p14.w,
        vertical: AppPadding.p10.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r14.r),
        border: Border.all(color: ColorManager.border),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: AppSize.s32.r,
            height: AppSize.s32.r,
            decoration: const BoxDecoration(
              color: ColorManager.lightPrimary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                IconAssets.mailPlus,
                width: AppSize.s16.r,
                height: AppSize.s16.r,
                colorFilter: const ColorFilter.mode(
                  ColorManager.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          SizedBox(width: AppSize.s12.w),
          Expanded(
            child: Text(
              _userEmail.isNotEmpty
                  ? _userEmail
                  : AppStrings.authVerificationText6,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textDirection: TextDirection.ltr,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSixDigitBoxes() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List<Widget>.generate(_otpLength, (int index) {
          return _buildSingleOtpBox(index);
        }),
      ),
    );
  }

  Widget _buildSingleOtpBox(int index) {
    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[
        _focusNodes[index],
        _controllers[index],
        _boxStatusNotifiers[index],
      ]),
      builder: (BuildContext context, _) {
        final bool? status = _boxStatusNotifiers[index].value;
        final bool isFocused = _focusNodes[index].hasFocus;
        final bool hasValue = _controllers[index].text.isNotEmpty;

        // Dynamic border and shadow color based on character type:
        // Digit => Green, Non-digit => Red, Focused empty => Primary terracotta, Unfocused empty => Border
        Color borderColor;
        Color fillColor;
        List<BoxShadow>? shadows;
        double borderWidth = 1.2;

        if (hasValue) {
          if (status == true) {
            // Digit -> Green!
            borderColor = ColorManager.brandGreen;
            fillColor = ColorManager.surface;
            borderWidth = 2.0;
            shadows = <BoxShadow>[
              BoxShadow(
                color: ColorManager.success.withAlpha(35),
                blurRadius: AppSize.s8,
                offset: const Offset(0, 2),
              ),
            ];
          } else {
            // Non-digit -> Red!
            borderColor = ColorManager.error;
            fillColor = ColorManager.errorContainer;
            borderWidth = 2.0;
            shadows = <BoxShadow>[
              BoxShadow(
                color: ColorManager.error.withAlpha(45),
                blurRadius: AppSize.s8,
                offset: const Offset(0, 2),
              ),
            ];
          }
        } else if (isFocused) {
          borderColor = ColorManager.primary;
          fillColor = ColorManager.surface;
          borderWidth = 1.8;
          shadows = <BoxShadow>[
            BoxShadow(
              color: ColorManager.primary.withAlpha(30),
              blurRadius: AppSize.s8,
              offset: const Offset(0, 2),
            ),
          ];
        } else {
          borderColor = ColorManager.border;
          fillColor = ColorManager.surfaceVariant;
        }

        return AnimatedContainer(
          duration: AppDuration.d200,
          width: AppSize.s46.w,
          height: AppSize.s56.h,
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(AppRadius.r14.r),
            border: Border.all(color: borderColor, width: borderWidth),
            boxShadow: shadows,
          ),
          alignment: Alignment.center,
          child: Focus(
            onKeyEvent: (FocusNode node, KeyEvent event) {
              if (event is KeyDownEvent &&
                  event.logicalKey == LogicalKeyboardKey.backspace &&
                  _controllers[index].text.isEmpty &&
                  index > 0) {
                _focusNodes[index - 1].requestFocus();
                _controllers[index - 1].clear();
                _boxStatusNotifiers[index - 1].value = null;
                _syncCodeComplete();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: Center(
              child: TextFormField(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                keyboardType: TextInputType.text,
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                inputFormatters: <TextInputFormatter>[
                  LengthLimitingTextInputFormatter(1),
                ],
                strutStyle: StrutStyle(
                  fontFamily: FontConstants.montserratFontFamily,
                  fontSize: FontSize.s24.sp,
                  height: AppSize.s1,
                  forceStrutHeight: true,
                ),
                style: TextStyle(
                  fontFamily: FontConstants.montserratFontFamily,
                  fontSize: FontSize.s24.sp,
                  fontWeight: FontWeightManager.extraBold,
                  color: (status == false)
                      ? ColorManager.error
                      : ColorManager.textPrimary,
                  height: 1.0,
                ),
                showCursor: true,
                cursorColor: ColorManager.primary,
                cursorWidth: 2.2,
                cursorHeight: AppSize.s24.h,
                cursorRadius: const Radius.circular(AppRadius.r2),
                decoration: const InputDecoration(
                  isDense: true,
                  isCollapsed: true,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  filled: false,
                ),
                onChanged: (String val) {
                  _handleBoxChanged(index, val);
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInlineStatusFeedback() {
    final String? inlineError = _inlineErrorNotifier.value;
    if (inlineError != null) {
      return Row(
        children: <Widget>[
          SvgPicture.asset(
            IconAssets.alertTriangle,
            width: AppSize.s14.r,
            height: AppSize.s14.r,
            colorFilter: const ColorFilter.mode(
              ColorManager.error,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(width: AppSize.s6.w),
          Expanded(
            child: Text(
              inlineError,
              style: getMediumStyle(
                color: ColorManager.error,
                fontSize: FontSize.s12,
              ),
            ),
          ),
        ],
      );
    }

    if (_isCodeCompleteNotifier.value) {
      return Row(
        children: <Widget>[
          Icon(
            Icons.check_circle_rounded,
            size: AppSize.s15.r,
            color: ColorManager.brandGreen,
          ),
          SizedBox(width: AppSize.s6.w),
          Text(
            AppStrings.authVerificationText7,
            style: getBoldStyle(
              color: ColorManager.brandGreen,
              fontSize: FontSize.s12,
            ),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }

  void _showSuccessPopDialog(BuildContext context, AuthSession? session) {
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
                  AppStrings.authVerificationText8,
                  style: getExtraBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s18,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppSize.s8.h),

                // Description
                Text(
                  AppStrings.authVerificationText9,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s13,
                    height: AppSize.s1_5,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: AppSize.s24.h),

                // Primary Action Button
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

                        // ── Navigation Contract based on session.isNewUser ───
                        // Server is the single source of truth:
                        // isNewUser == true  → Select-User-Type screen
                        // isNewUser == false → Home screen directly
                        final bool isNewUser = session?.isNewUser ?? false;

                        if (isNewUser) {
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            Routes.selectUserRoute,
                            (Route<dynamic> route) => false,
                          );
                          return;
                        }

                        Navigator.of(context).pushNamedAndRemoveUntil(
                          Routes.homeRoute,
                          (Route<dynamic> route) => false,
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
                            AppStrings.authVerificationText10,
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
              ],
            ),
          ),
        );
      },
    );
  }
}
