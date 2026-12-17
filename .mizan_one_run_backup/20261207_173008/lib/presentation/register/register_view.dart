import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/register/cubit/register_cubit.dart';
import 'package:mizan/presentation/register/cubit/register_state.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/register/widgets/register_header_section.dart';
import 'package:mizan/presentation/register/widgets/mizan_text_field.dart';
import 'package:mizan/presentation/register/widgets/register_button.dart';
import 'package:mizan/presentation/register/widgets/step_indicator.dart';
import 'package:mizan/presentation/register/widgets/validation_hint_card.dart';

// ─────────────────────────────────────────────────────────────────────────────
// RegisterView — Mizan design system compliant
// ─────────────────────────────────────────────────────────────────────────────
class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RegisterCubit>(
      create: (_) => getIt<RegisterCubit>(),
      child: const _RegisterScreen(),
    );
  }
}

class _RegisterScreen extends StatefulWidget {
  const _RegisterScreen();

  @override
  State<_RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<_RegisterScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: AppAnimation.screenEntranceSlow,
    );
    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: AppAnimation.easeOut,
    );
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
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
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listenWhen: (RegisterState prev, RegisterState curr) =>
          prev.flowState != curr.flowState ||
          (curr.registerSuccess && !prev.registerSuccess),
      listener: (BuildContext ctx, RegisterState state) {
        if (state.registerSuccess) {
          FlowDialog.dismiss(ctx);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!ctx.mounted) return;
            ctx.read<RegisterCubit>().resetSuccess();
            Navigator.of(ctx).pushNamed(
              Routes.authVerificationRoute,
              arguments: AuthVerificationArgs(
                email: state.email,
                isFromRegistration: true,
              ),
            );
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
                  SizedBox(height: AppSize.s24.h),

                  // ── Header ──────────────────────────────────────────────
                  const RegisterHeaderSection(),

                  SizedBox(height: AppSize.s32.h),

                  // ── Progress indicator ───────────────────────────────────
                  const StepIndicator(currentStep: 1, totalSteps: 3),

                  SizedBox(height: AppSize.s28.h),

                  // ── Title ────────────────────────────────────────────────
                  Text(
                    AppStrings.registerViewText1,
                    style: getExtraBoldStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s26,
                    ),
                  ),
                  SizedBox(height: AppSize.s6.h),
                  Text(
                    AppStrings.registerViewText2,
                    style: getRegularStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s14,
                    ),
                  ),

                  SizedBox(height: AppSize.s28.h),

                  // ── First Name ────────────────────────────────────────────
                  _buildLabel(AppStrings.registerViewText3),
                  SizedBox(height: AppSize.s6.h),
                  BlocBuilder<RegisterCubit, RegisterState>(
                    buildWhen: (RegisterState p, RegisterState c) =>
                        p.firstNameTouched != c.firstNameTouched ||
                        p.isFirstNameValid != c.isFirstNameValid,
                    builder: (BuildContext ctx, RegisterState state) {
                      return MizanTextField(
                        controller: _firstNameController,
                        hintText: AppStrings.registerViewText4,
                        keyboardType: TextInputType.name,
                        textDirection: TextDirection.ltr,
                        prefixIcon: IconAssets.user,
                        showError:
                            state.firstNameTouched && !state.isFirstNameValid,
                        errorText: _firstNameHint(state),
                        onChanged: (String val) {
                          ctx.read<RegisterCubit>().touchFirstName();
                          ctx.read<RegisterCubit>().setFirstName(val);
                        },
                        showSuccess:
                            state.firstNameTouched && state.isFirstNameValid,
                      );
                    },
                  ),

                  SizedBox(height: AppSize.s16.h),

                  // ── Last Name ─────────────────────────────────────────────
                  _buildLabel(AppStrings.registerViewText5),
                  SizedBox(height: AppSize.s6.h),
                  BlocBuilder<RegisterCubit, RegisterState>(
                    buildWhen: (RegisterState p, RegisterState c) =>
                        p.lastNameTouched != c.lastNameTouched ||
                        p.isLastNameValid != c.isLastNameValid,
                    builder: (BuildContext ctx, RegisterState state) {
                      return MizanTextField(
                        controller: _lastNameController,
                        hintText: AppStrings.registerViewText6,
                        keyboardType: TextInputType.name,
                        textDirection: TextDirection.ltr,
                        prefixIcon: IconAssets.user,
                        showError:
                            state.lastNameTouched && !state.isLastNameValid,
                        errorText: _lastNameHint(state),
                        onChanged: (String val) {
                          ctx.read<RegisterCubit>().touchLastName();
                          ctx.read<RegisterCubit>().setLastName(val);
                        },
                        showSuccess:
                            state.lastNameTouched && state.isLastNameValid,
                      );
                    },
                  ),

                  SizedBox(height: AppSize.s16.h),

                  // ── Email ─────────────────────────────────────────────────
                  _buildLabel(AppStrings.contactEmail),
                  SizedBox(height: AppSize.s6.h),
                  BlocBuilder<RegisterCubit, RegisterState>(
                    buildWhen: (RegisterState p, RegisterState c) =>
                        p.emailTouched != c.emailTouched ||
                        p.isEmailValid != c.isEmailValid,
                    builder: (BuildContext ctx, RegisterState state) {
                      return MizanTextField(
                        controller: _emailController,
                        hintText: 'example@gmail.com',
                        keyboardType: TextInputType.emailAddress,
                        textDirection: TextDirection.ltr,
                        prefixIcon: IconAssets.mailPlus,
                        showError: state.emailTouched && !state.isEmailValid,
                        errorText: _emailHint(state),
                        onChanged: (String val) {
                          ctx.read<RegisterCubit>().touchEmail();
                          ctx.read<RegisterCubit>().setEmail(val);
                        },
                        showSuccess: state.emailTouched && state.isEmailValid,
                      );
                    },
                  ),

                  SizedBox(height: AppSize.s12.h),

                  // ── Validation info card ──────────────────────────────────
                  const ValidationHintCard(),

                  SizedBox(height: AppSize.s32.h),

                  // ── Register Button ───────────────────────────────────────
                  BlocBuilder<RegisterCubit, RegisterState>(
                    buildWhen: (RegisterState p, RegisterState c) =>
                        p.isAllValid != c.isAllValid ||
                        (p.flowState is LoadingState) !=
                            (c.flowState is LoadingState),
                    builder: (BuildContext ctx, RegisterState state) {
                      return RegisterButton(
                        isEnabled:
                            state.isAllValid &&
                            state.flowState is! LoadingState,
                        onPressed: () {
                          FocusScope.of(ctx).unfocus();
                          ctx.read<RegisterCubit>().register();
                        },
                      );
                    },
                  ),

                  SizedBox(height: AppSize.s20.h),

                  // ── Already have account ──────────────────────────────────
                  Center(
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: RichText(
                        text: TextSpan(
                          text: AppStrings.registerViewText7,
                          style: getRegularStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s14,
                          ),
                          children: <InlineSpan>[
                            TextSpan(
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushNamed(
                                    context,
                                    Routes.sendOtpRoute,
                                    arguments: _emailController.text,
                                  );
                                },
                              text: AppStrings.loginTitle,
                              style: getBoldStyle(
                                color: ColorManager.primary,
                                fontSize: FontSize.s14,
                              ),
                            ),
                          ],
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
      style: getMediumStyle(
        color: ColorManager.textPrimary,
        fontSize: FontSize.s14,
      ),
    );
  }

  String? _firstNameHint(RegisterState state) {
    if (!state.firstNameTouched) return null;
    final String v = _firstNameController.text;
    if (v.isEmpty) return AppStrings.registerViewText8;
    if (v[0] != v[0].toUpperCase()) {
      return AppStrings.registerViewText9;
    }
    return AppStrings.registerViewText10;
  }

  String? _lastNameHint(RegisterState state) {
    if (!state.lastNameTouched) return null;
    final String v = _lastNameController.text;
    if (v.isEmpty) return AppStrings.registerViewText11;
    if (v[0] != v[0].toUpperCase()) {
      return AppStrings.registerViewText9;
    }
    return AppStrings.registerViewText10;
  }

  String? _emailHint(RegisterState state) {
    if (!state.emailTouched) return null;
    final String v = _emailController.text;
    if (v.isEmpty) return AppStrings.registerViewText12;
    return AppStrings.registerViewText13;
  }
}
