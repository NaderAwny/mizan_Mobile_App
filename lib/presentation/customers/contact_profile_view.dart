// ─────────────────────────────────────────────────────────────
// ContactProfileView — Mizan design system & Figma Node #3:1234 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/customers/contact_profile_cubit/contact_profile_cubit.dart';
import 'package:mizan/presentation/customers/contact_profile_cubit/contact_profile_state.dart';
import 'package:mizan/presentation/customers/widgets/contact_profile_content.dart';
import 'package:mizan/presentation/customers/widgets/delete_contact_bottom_sheet.dart';
import 'package:mizan/presentation/operations/quick_transaction_args.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class ContactProfileView extends StatelessWidget {
  final String contactId;

  const ContactProfileView({super.key, required this.contactId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ContactProfileCubit>(
      create: (_) => getIt<ContactProfileCubit>()..getProfile(contactId),
      child: _ContactProfileScreen(contactId: contactId),
    );
  }
}

class _ContactProfileScreen extends StatelessWidget {
  final String contactId;

  const _ContactProfileScreen({required this.contactId});

  void _onEdit(BuildContext context, ContactProfile profile) async {
    final Contact contact = Contact(
      id: profile.contactId,
      name: profile.contactName,
      phoneNumber: profile.phoneNumber,
      notes: '',
      isVip: profile.isVip,
      contactEmail: profile.contactEmail,
      whatsAppOptIn: profile.whatsAppOptIn,
      whatsAppOptInAt: profile.whatsAppOptInAt,
      createdAt: '',
      updatedAt: '',
    );
    final Object? result = await context.push(
      Routes.contactFormRoute,
      extra: contact,
    );
    if (result == true && context.mounted) {
      context.read<ContactProfileCubit>().getProfile(contactId);
    }
  }

  void _onDelete(BuildContext context, ContactProfile profile) {
    DeleteContactBottomSheet.show(
      context,
      contactName: profile.contactName,
      onConfirmDelete: () {
        context.read<ContactProfileCubit>().deleteContact();
      },
    );
  }

  void _onAddTransaction(BuildContext context, ContactProfile profile) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: ColorManager.transparent,
      builder: (BuildContext ctx) => Container(
        padding: EdgeInsets.all(AppPadding.p20.r),
        decoration: BoxDecoration(
          color: ColorManager.background,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppRadius.r24.r),
            topRight: Radius.circular(AppRadius.r24.r),
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: ColorManager.black.withAlpha(20),
              blurRadius: AppSize.s20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: Container(
                width: AppSize.s44.w,
                height: AppSize.s4.h,
                decoration: BoxDecoration(
                  color: ColorManager.borderDark,
                  borderRadius: BorderRadius.circular(AppRadius.r10.r),
                ),
              ),
            ),
            SizedBox(height: AppSize.s16.h),
            Text(
              AppStrings.contactProfileViewText1,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s16,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSize.s4.h),
            Text(
              AppStrings.contactProfileViewText2(profile.contactName),
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s12,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSize.s20.h),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(AppPadding.p8.r),
                decoration: BoxDecoration(
                  color: ColorManager.lightPrimary,
                  borderRadius: BorderRadius.circular(AppRadius.r10.r),
                ),
                child: SvgPicture.asset(
                  IconAssets.shoppingBag,
                  width: AppSize.s20.r,
                  height: AppSize.s20.r,
                  colorFilter: const ColorFilter.mode(
                    ColorManager.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              title: Text(
                AppStrings.contactProfileViewText3,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s14,
                ),
              ),
              subtitle: Text(
                AppStrings.contactProfileViewText4,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s12,
                ),
              ),
              trailing: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: AppSize.s14,
              ),
              onTap: () async {
                Navigator.pop(ctx);
                final Object? res = await context.push(
                  Routes.quickSaleRoute,
                  extra: QuickTransactionArgs(
                    contactId: profile.contactId,
                    contactName: profile.contactName,
                    isVip: profile.isVip,
                    initialType: "Sale",
                  ),
                );
                if (res == true && context.mounted) {
                  context.read<ContactProfileCubit>().getProfile(contactId);
                }
              },
            ),
            SizedBox(height: AppSize.s8.h),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(AppPadding.p8.r),
                decoration: BoxDecoration(
                  color: ColorManager.lightSecondary,
                  borderRadius: BorderRadius.circular(AppRadius.r10.r),
                ),
                child: SvgPicture.asset(
                  IconAssets.arrowUpRight,
                  width: AppSize.s20.r,
                  height: AppSize.s20.r,
                  colorFilter: const ColorFilter.mode(
                    ColorManager.secondary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              title: Text(
                AppStrings.contactProfileViewText5,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s14,
                ),
              ),
              subtitle: Text(
                AppStrings.contactProfileViewText6,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s12,
                ),
              ),
              trailing: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: AppSize.s14,
              ),
              onTap: () async {
                Navigator.pop(ctx);
                final Object? res = await context.push(
                  Routes.quickPurchaseRoute,
                  extra: QuickTransactionArgs(
                    contactId: profile.contactId,
                    contactName: profile.contactName,
                    isVip: profile.isVip,
                    initialType: "Purchase",
                  ),
                );
                if (res == true && context.mounted) {
                  context.read<ContactProfileCubit>().getProfile(contactId);
                }
              },
            ),
            SizedBox(height: AppSize.s12.h),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ContactProfileCubit, ContactProfileState>(
      listenWhen: (ContactProfileState prev, ContactProfileState curr) =>
          prev.flowState != curr.flowState ||
          (curr.isDeleted && !prev.isDeleted),
      listener: (BuildContext context, ContactProfileState state) {
        if (state.isDeleted) {
          FlowDialog.dismiss(context);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) {
              context.popOrGo(Routes.customersRoute, true);
            }
          });
          return;
        }
        FlowDialog.handle(context, state.flowState);
      },
      buildWhen: (ContactProfileState prev, ContactProfileState curr) =>
          prev.data != curr.data ||
          prev.flowState != curr.flowState ||
          prev.isUpdatingWhatsAppOptIn != curr.isUpdatingWhatsAppOptIn,
      builder: (BuildContext context, ContactProfileState state) {
        final ContactProfile? profile = state.data;

        return Scaffold(
          backgroundColor: ColorManager.background,
          appBar: AppBar(
            backgroundColor: ColorManager.surface,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            leading: Padding(
              padding: EdgeInsets.all(AppPadding.p8.r),
              child: Container(
                decoration: BoxDecoration(
                  color: ColorManager.surfaceVariant,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ColorManager.border,
                    width: AppSize.s1,
                  ),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: ColorManager.textPrimary,
                    size: AppSize.s16.r,
                  ),
                  onPressed: () => context.popOrGo(Routes.customersRoute),
                ),
              ),
            ),
            title: Column(
              children: <Widget>[
                Text(
                  AppStrings.clientDetails,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
                SizedBox(height: AppSize.s2.h),
                Text(
                  AppStrings.financialProfile,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s11,
                  ),
                ),
              ],
            ),
            actions: <Widget>[
              if (profile != null) ...<Widget>[
                IconButton(
                  icon: Icon(
                    Icons.edit_outlined,
                    color: ColorManager.textPrimary,
                    size: AppSize.s20.r,
                  ),
                  onPressed: () => _onEdit(context, profile),
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: ColorManager.error,
                    size: AppSize.s20.r,
                  ),
                  onPressed: () => _onDelete(context, profile),
                ),
              ],
              SizedBox(width: AppSize.s6.w),
            ],
          ),
          body:
              state.flowState?.renderFullScreen(
                context,
                content: profile == null
                    ? const SizedBox.shrink()
                    : ContactProfileContent(
                        profile: profile,
                        onAddTransaction: () =>
                            _onAddTransaction(context, profile),
                        onWhatsAppOptInChanged: (bool value) => context
                            .read<ContactProfileCubit>()
                            .setWhatsAppOptIn(value),
                        isUpdatingWhatsAppOptIn:
                            state.isUpdatingWhatsAppOptIn,
                      ),
                onRetry: () =>
                    context.read<ContactProfileCubit>().getProfile(contactId),
              ) ??
              (profile == null
                  ? const SizedBox.shrink()
                  : ContactProfileContent(
                      profile: profile,
                      onAddTransaction: () =>
                          _onAddTransaction(context, profile),
                      onWhatsAppOptInChanged: (bool value) => context
                          .read<ContactProfileCubit>()
                          .setWhatsAppOptIn(value),
                      isUpdatingWhatsAppOptIn: state.isUpdatingWhatsAppOptIn,
                    )),
        );
      },
    );
  }
}
