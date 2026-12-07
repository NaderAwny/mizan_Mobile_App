import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/get_profile_model/get_profile_model.dart';
import 'package:mizan/presentation/get_profile/cubit/get_profile_state.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'info_row.dart';
import 'logout_button.dart';
import 'profile_divider.dart';
import 'profile_hero_header.dart';
import 'profile_info_card.dart';
import 'section_title.dart';
import 'status_chip.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Profile Content
// ─────────────────────────────────────────────────────────────────────────────
class ProfileContent extends StatelessWidget {
  final GetProfileState state;
  const ProfileContent({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final GetProfileModel? profile = state.data;

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: <Widget>[
            // ── Hero Header ─────────────────────────────────────────────────
            ProfileHeroHeader(
              firstName: profile?.firstName ?? '',
              lastName: profile?.lastName ?? '',
              email: profile?.email ?? '',
              userType: profile?.userType ?? '',
              isActive: profile?.isActive ?? false,
            ),

            SizedBox(height: AppSize.s20.h),

            // ── Info Cards ───────────────────────────────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Account Info Section
                  const SectionTitle(title: AppStrings.profileAccountInfo),
                  SizedBox(height: AppSize.s12.h),
                  ProfileInfoCard(
                    children: <Widget>[
                      InfoRow(
                        icon: IconAssets.user,
                        label: AppStrings.profileFullName,
                        value:
                            '${profile?.firstName ?? ''} ${profile?.lastName ?? ''}'
                                .trim(),
                      ),
                      const Divider(),
                      InfoRow(
                        icon: IconAssets.mailPlus,
                        label: AppStrings.profileEmail,
                        value: profile?.email ?? '—',
                        isLtr: true,
                      ),
                      const Divider(),
                      InfoRow(
                        icon: IconAssets.shieldCheck,
                        label: AppStrings.profileAccountStatus,
                        valueWidget: StatusChip(
                          isActive: profile?.isActive ?? false,
                        ),
                      ),
                      const ProfileDivider(),
                      InfoRow(
                        icon: IconAssets.users,
                        label: AppStrings.profileUserType,
                        value: _mapUserType(profile?.userType ?? ''),
                      ),
                    ],
                  ),

                  // Shop Info Section (only if shop exists)
                  if (profile?.shop != null) ...<Widget>[
                    SizedBox(height: AppSize.s20.h),
                    const SectionTitle(title: AppStrings.profileShopInfo),
                    SizedBox(height: AppSize.s12.h),
                    ProfileInfoCard(
                      children: <Widget>[
                        InfoRow(
                          icon: IconAssets.store,
                          label: AppStrings.shopNameLabel,
                          value: profile!.shop!.shopName.isNotEmpty
                              ? profile.shop!.shopName
                              : '—',
                        ),
                        if (profile.shop!.address.isNotEmpty) ...<Widget>[
                          const ProfileDivider(),
                          InfoRow(
                            icon: IconAssets.mapPin,
                            label: AppStrings.addressLabel,
                            value: profile.shop!.address,
                          ),
                        ],
                      ],
                    ),
                  ],

                  SizedBox(height: AppSize.s24.h),

                  // ── Logout Button ────────────────────────────────────────
                  const LogoutButton(),

                  SizedBox(height: AppSize.s32.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _mapUserType(String type) {
    switch (type.toLowerCase()) {
      case 'merchant':
        return AppStrings.merchantTypeTitle;
      case 'customer':
        return AppStrings.customerTypeTitle;
      default:
        return type.isEmpty ? '—' : type;
    }
  }
}
