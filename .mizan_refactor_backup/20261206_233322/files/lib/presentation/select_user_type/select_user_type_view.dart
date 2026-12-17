import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/app/di.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer_impl.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/select_user_type/select_user_type_cubit/select_user_type_cubit.dart';
import 'package:mizan/presentation/select_user_type/select_user_type_cubit/select_user_type_state.dart';

// ─────────────────────────────────────────────────────────────────────────────
// SelectUserTypeView — Account Setup / تحديد نوع الحساب
// Matches Figma Design System: Node #2025:10 to the letter
// Supports dynamic merchant fields (Shop Name & Address) with interactive map pin
// ─────────────────────────────────────────────────────────────────────────────
class SelectUserTypeView extends StatelessWidget {
  const SelectUserTypeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SelectUserTypeCubit>(
      create: (_) => getIt<SelectUserTypeCubit>(),
      child: const _SelectUserTypeScreen(),
    );
  }
}

class _SelectUserTypeScreen extends StatefulWidget {
  const _SelectUserTypeScreen();

  @override
  State<_SelectUserTypeScreen> createState() => _SelectUserTypeScreenState();
}

class _SelectUserTypeScreenState extends State<_SelectUserTypeScreen>
    with SingleTickerProviderStateMixin {
  // Controllers for shop owner details
  final TextEditingController _shopNameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: AppAnimation.screenEntrance,
    );
    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: AppAnimation.easeOut,
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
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
    _shopNameController.dispose();
    _addressController.dispose();
    _animController.dispose();
    super.dispose();
  }

  bool _isShopNameValid(SelectUserTypeState s) {
    if (s.selectedType != 'shop_owner') return true;
    final String name = _shopNameController.text.trim();
    return name.isNotEmpty && name.length <= 100;
  }

  bool _canProceed(SelectUserTypeState s) {
    if (s.selectedType == null) return false;
    if (s.selectedType == 'shop_owner') return _isShopNameValid(s);
    return true;
  }

  void _onConfirm(BuildContext context, SelectUserTypeState s) {
    if (!_canProceed(s)) {
      if (s.selectedType == 'shop_owner') {
        context.read<SelectUserTypeCubit>().touchShopName();
      }
      return;
    }

    FocusScope.of(context).unfocus();
    final SelectUserTypeCubit cubit = context.read<SelectUserTypeCubit>();

    final String? shopName = s.selectedType == 'shop_owner'
        ? _shopNameController.text.trim()
        : null;

    final String? address =
        (s.selectedType == 'shop_owner' &&
            _addressController.text.trim().isNotEmpty)
        ? _addressController.text.trim()
        : null;

    cubit.selectUserType(
      userType: s.selectedType!,
      shopName: shopName,
      address: address,
    );
  }

  // ignore: unused_element
  void _onSkip(BuildContext context) {
    FocusScope.of(context).unfocus();
    Navigator.of(context).pushNamedAndRemoveUntil(
      Routes.onBoardingRoute,
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SelectUserTypeCubit, SelectUserTypeState>(
      listenWhen: (SelectUserTypeState prev, SelectUserTypeState curr) =>
          prev.flowState != curr.flowState ||
          (curr.data != null && prev.data == null),
      listener: (BuildContext ctx, SelectUserTypeState state) {
        if (state.data != null) {
          FlowDialog.dismiss(ctx);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!ctx.mounted) return;
            Navigator.of(ctx).pushNamedAndRemoveUntil(
              Routes.homeRoute,
              (Route<dynamic> route) => false,
            );
          });
          return;
        }
        FlowDialog.handle(ctx, state.flowState);
      },
      child: Scaffold(
        backgroundColor: ColorManager.background,
        body: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SafeArea(
      child: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p24.w,
              vertical: AppPadding.p12.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // ── Header Bar (Figma Node #2025:20) ────────────────────────
                _buildHeaderBar(context),

                SizedBox(height: 28.h),

                // ── Title Block (Figma Node #2025:29) ───────────────────────
                _buildTitleBlock(),

                SizedBox(height: 28.h),

                // ── Account Types Selection (Figma Node #2025:32) ───────────
                BlocSelector<
                  SelectUserTypeCubit,
                  SelectUserTypeState,
                  String?
                >(
                  selector: (SelectUserTypeState s) => s.selectedType,
                  builder: (BuildContext ctx, String? selectedType) =>
                      _buildAccountTypesSection(ctx, selectedType),
                ),

                // ── Dynamic Business Form for Shop Owner (Figma Node #2025:50)
                BlocBuilder<SelectUserTypeCubit, SelectUserTypeState>(
                  buildWhen:
                      (SelectUserTypeState p, SelectUserTypeState c) =>
                          p.selectedType != c.selectedType ||
                          p.shopNameTouched != c.shopNameTouched,
                  builder: (BuildContext ctx, SelectUserTypeState s) {
                    return AnimatedSize(
                      duration: AppDuration.d300,
                      curve: Curves.easeInOut,
                      child: s.selectedType == 'shop_owner'
                          ? _buildShopOwnerForm(s)
                          : const SizedBox.shrink(),
                    );
                  },
                ),

                SizedBox(height: 32.h),

                // ── Primary Action Button ("تأكيد ومتابعة") ──────────────────
                BlocBuilder<SelectUserTypeCubit, SelectUserTypeState>(
                  buildWhen:
                      (SelectUserTypeState p, SelectUserTypeState c) =>
                          p.selectedType != c.selectedType ||
                          p.shopNameTouched != c.shopNameTouched ||
                          (p.flowState is LoadingState) !=
                              (c.flowState is LoadingState),
                  builder: (BuildContext ctx, SelectUserTypeState s) =>
                      _buildActionButton(ctx, s, s.flowState is LoadingState),
                ),

                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Header Bar with Step Indicator ("الخطوة ٣ من ٣") and Skip Action ("تخطي")
  Widget _buildHeaderBar(BuildContext context) {
    // return Row(
    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //   crossAxisAlignment: CrossAxisAlignment.center,
    //   children: <Widget>[
    //     // Skip Button (تخطي)
    //     GestureDetector(
    //       onTap: () => _onSkip(context),
    //       behavior: HitTestBehavior.opaque,
    //       child: Padding(
    //         padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 2.w),
    //         child: Text(
    //           AppStrings.skip,
    //           style: getBoldStyle(
    //             color: ColorManager.primary,
    //             fontSize: FontSize.s14,
    //           ),
    //         ),
    //       ),
    //     ),

    // Step Indicator (الخطوة ٣ من ٣ + 3 Dots)
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text(
          AppStrings.step3Of3,
          style: getBoldStyle(
            color: ColorManager.textTertiary,
            fontSize: FontSize.s12,
          ),
        ),
        SizedBox(width: 8.w),
        // Dots: 2 dots + 1 active pill
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            _buildDot(isPill: false),
            SizedBox(width: 4.w),
            _buildDot(isPill: false),
            SizedBox(width: 4.w),
            _buildDot(isPill: true),
          ],
        ),
      ],
    );
  }

  Widget _buildDot({required bool isPill}) {
    if (isPill) {
      return Container(
        width: 16.w,
        height: 6.h,
        decoration: BoxDecoration(
          color: ColorManager.primary,
          borderRadius: BorderRadius.circular(3.r),
        ),
      );
    }
    return Container(
      width: 6.r,
      height: 6.r,
      decoration: const BoxDecoration(
        color: ColorManager.primary,
        shape: BoxShape.circle,
      ),
    );
  }

  /// Title Block ("إعداد الحساب" + Subtitle)
  Widget _buildTitleBlock() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppStrings.accountSetupTitle,
          style: getBlackStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s24,
            height: 1.35,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          AppStrings.accountSetupSubtitle,
          style: getMediumStyle(
            color: ColorManager.textSecondary,
            fontSize: FontSize.s14,
            height: 1.45,
          ),
        ),
      ],
    );
  }

  /// Account Types Section ("نوع الحساب" + Merchant & Customer Cards)
  Widget _buildAccountTypesSection(BuildContext context, String? selectedType) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppStrings.accountType,
          style: getBoldStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s14,
          ),
        ),
        SizedBox(height: 12.h),

        // Merchant / Shop Owner Card (Figma Node #2025:34)
        _UserTypeSelectionCard(
          title: AppStrings.merchantTypeTitle,
          subtitle: AppStrings.merchantTypeSubtitle,
          icon: IconAssets.store,
          isSelected: selectedType == 'shop_owner',
          onTap: () {
            context.read<SelectUserTypeCubit>().setSelectedType('shop_owner');
          },
        ),

        SizedBox(height: 12.h),

        // Customer / Agent Card (Figma Node #2025:42)
        _UserTypeSelectionCard(
          title: AppStrings.customerTypeTitle,
          subtitle: AppStrings.customerTypeSubtitle,
          icon: IconAssets.user,
          isSelected: selectedType == 'customer',
          onTap: () {
            context.read<SelectUserTypeCubit>().setSelectedType('customer');
          },
        ),
      ],
    );
  }

  /// Dynamic Business Form: Divider line + Shop Name + Address with Map Pin
  Widget _buildShopOwnerForm(SelectUserTypeState s) {
    final bool hasShopNameError =
        s.shopNameTouched && _shopNameController.text.trim().isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Divider Line (Figma Node #2025:49)
        Container(
          width: double.infinity,
          height: 1.0,
          color: ColorManager.divider,
          margin: EdgeInsets.symmetric(vertical: 24.h),
        ),

        // Section Title: بيانات النشاط التجاري (Figma Node #2025:51)
        Text(
          AppStrings.businessInfo,
          style: getBoldStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s14,
          ),
        ),

        SizedBox(height: 16.h),

        // Field 1: اسم المحل / النشاط (Figma Node #2025:52)
        Text(
          AppStrings.shopNameLabel,
          style: getBoldStyle(
            color: ColorManager.textSecondary,
            fontSize: FontSize.s12,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: _shopNameController,
          maxLength: 100,
          textDirection: TextDirection.rtl,
          style: getMediumStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s14,
          ),
          onChanged: (String val) {
            context.read<SelectUserTypeCubit>().touchShopName();
          },
          decoration: InputDecoration(
            counterText: "",
            hintText: AppStrings.shopNameHint,
            hintStyle: getMediumStyle(
              color: ColorManager.textTertiary,
              fontSize: FontSize.s14,
            ),
            filled: true,
            fillColor: ColorManager.surface,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
              borderSide: BorderSide(
                color: hasShopNameError
                    ? ColorManager.error
                    : ColorManager.border,
                width: hasShopNameError ? 1.5 : 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
              borderSide: BorderSide(
                color: hasShopNameError
                    ? ColorManager.error
                    : ColorManager.primary,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
              borderSide: const BorderSide(
                color: ColorManager.error,
                width: 1.5,
              ),
            ),
          ),
        ),

        if (hasShopNameError) ...<Widget>[
          SizedBox(height: 6.h),
          Row(
            children: <Widget>[
              SvgPicture.asset(
                IconAssets.alertTriangle,
                width: 13.r,
                height: 13.r,
                colorFilter: const ColorFilter.mode(
                  ColorManager.error,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: 6.w),
              Text(
                AppStrings.shopNameRequired,
                style: getRegularStyle(
                  color: ColorManager.error,
                  fontSize: FontSize.s12,
                ),
              ),
            ],
          ),
        ],

        SizedBox(height: 16.h),

        // Field 2: العنوان مع زر تحديد الموقع (Figma Node #2025:56 & #2025:58)
        Text(
          AppStrings.addressLabel,
          style: getBoldStyle(
            color: ColorManager.textSecondary,
            fontSize: FontSize.s12,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: _addressController,
          textDirection: TextDirection.rtl,
          style: getMediumStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s14,
          ),
          decoration: InputDecoration(
            hintText: AppStrings.addressHint,
            hintStyle: getMediumStyle(
              color: ColorManager.textTertiary,
              fontSize: FontSize.s14,
            ),
            filled: true,
            fillColor: ColorManager.surface,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
              borderSide: const BorderSide(
                color: ColorManager.border,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
              borderSide: const BorderSide(
                color: ColorManager.primary,
                width: 1.5,
              ),
            ),
            // Map Location Link Button (Figma Node #2025:59)
            suffixIcon: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              child: InkWell(
                onTap: () {
                  if (_addressController.text.trim().isEmpty) {
                    _addressController.text = 'القاهرة، مصر';
                  }
                },
                borderRadius: BorderRadius.circular(AppRadius.r8.r),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: ColorManager.lightPrimary,
                    borderRadius: BorderRadius.circular(AppRadius.r8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      SvgPicture.asset(
                        IconAssets.mapPin,
                        width: 14.r,
                        height: 14.r,
                        colorFilter: const ColorFilter.mode(
                          ColorManager.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        AppStrings.setLocation,
                        style: getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: FontSize.s12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Primary Action Button ("تأكيد ومتابعة")
  Widget _buildActionButton(
    BuildContext context,
    SelectUserTypeState s,
    bool isLoading,
  ) {
    final bool isEnabled = _canProceed(s) && !isLoading;

    return AnimatedOpacity(
      duration: AppDuration.d300,
      opacity: isEnabled ? 1.0 : 0.5,
      child: SizedBox(
        width: double.infinity,
        height: 52.h,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: isEnabled ? ColorManager.primaryGradient : null,
            color: isEnabled ? null : ColorManager.border,
            borderRadius: BorderRadius.circular(AppRadius.r14.r),
            boxShadow: isEnabled
                ? const <BoxShadow>[AppShadows.fabShadow]
                : null,
          ),
          child: ElevatedButton(
            onPressed: isEnabled ? () => _onConfirm(context, s) : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.transparent,
              shadowColor: ColorManager.transparent,
              foregroundColor: ColorManager.white,
              disabledForegroundColor: ColorManager.textTertiary,
              disabledBackgroundColor: ColorManager.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r14.r),
              ),
              padding: EdgeInsets.zero,
            ),
            child: isLoading
                ? SizedBox(
                    width: 22.r,
                    height: 22.r,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2.2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        ColorManager.white,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        AppStrings.confirmAndContinue,
                        style: getBoldStyle(
                          color: isEnabled
                              ? ColorManager.white
                              : ColorManager.textTertiary,
                          fontSize: FontSize.s15,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(
                        Icons.arrow_back_rounded,
                        color: isEnabled
                            ? ColorManager.white
                            : ColorManager.textTertiary,
                        size: 18.r,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// User Type Selection Card Widget
// Matches Figma: Node #2025:34 & Node #2025:42
// ─────────────────────────────────────────────────────────────────────────────
class _UserTypeSelectionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _UserTypeSelectionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppDuration.d200,
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(
          color: isSelected ? ColorManager.primary : ColorManager.border,
          width: isSelected ? 2.0 : 1.0,
        ),
        boxShadow: isSelected
            ? <BoxShadow>[
                BoxShadow(
                  color: ColorManager.primary.withAlpha(25),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.r16.r),
          child: Padding(
            padding: EdgeInsets.all(AppPadding.p16.r),
            child: Row(
              children: <Widget>[
                // Radio Indicator (Figma Node #2025:35 & #2025:43)
                AnimatedContainer(
                  duration: AppDuration.d200,
                  width: 22.r,
                  height: 22.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorManager.surface,
                    border: Border.all(
                      color: isSelected
                          ? ColorManager.primary
                          : ColorManager.border,
                      width: 2.0,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            width: 12.r,
                            height: 12.r,
                            decoration: const BoxDecoration(
                              color: ColorManager.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      : null,
                ),

                SizedBox(width: 16.w),

                // Text Content: Title & Subtitle (Figma Node #2025:37)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        title,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s14,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        subtitle,
                        style: getMediumStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s12,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 12.w),

                // Icon Background Container (Figma Node #2025:40 & #2025:47)
                AnimatedContainer(
                  duration: AppDuration.d200,
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorManager.lightSecondary
                        : ColorManager.background,
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      icon,
                      width: 22.r,
                      height: 22.r,
                      colorFilter: ColorFilter.mode(
                        isSelected
                            ? ColorManager.primary
                            : ColorManager.textSecondary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
