import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// Contact Card for Contacts Directory (Figma Node #3:206)
class ContactCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onTap;
  final VoidCallback onToggleVip;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ContactCard({
    super.key,
    required this.contact,
    required this.onTap,
    required this.onToggleVip,
    this.onEdit,
    this.onDelete,
  });

  Color _getAvatarBg(String name) {
    if (name.isEmpty) return ColorManager.lightPrimary;
    final int code = name.codeUnitAt(0);
    const List<Color> colors = <Color>[
      ColorManager.infoContainer, // Lavender
      ColorManager.lightPrimary, // Peach / Light Terracotta
      ColorManager.successBg, // Mint Green
      ColorManager.lightSecondary, // Soft Gold
      ColorManager.cFFE6EEF8, // Soft Blue
    ];
    return colors[code % colors.length];
  }

  Color _getAvatarTextColor(String name) {
    if (name.isEmpty) return ColorManager.primary;
    final int code = name.codeUnitAt(0);
    const List<Color> textColors = <Color>[
      ColorManager.cFF5B3F8A,
      ColorManager.darkPrimary,
      ColorManager.success,
      ColorManager.cFF9E7226,
      ColorManager.cFF2B5B84,
    ];
    return textColors[code % textColors.length];
  }

  String _getInitialLetter(String name) {
    final String trimmed = name.trim();
    if (trimmed.isEmpty) return AppStrings.contactCardText1;
    return trimmed.substring(0, 1);
  }

  @override
  Widget build(BuildContext context) {
    final String initial = _getInitialLetter(contact.name);
    final Color avatarBg = _getAvatarBg(contact.name);
    final Color avatarTextColor = _getAvatarTextColor(contact.name);

    return Container(
      margin: EdgeInsets.only(bottom: AppMargin.m10.h),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(
          color: contact.isVip
              ? ColorManager.secondary.withAlpha(120)
              : ColorManager.border,
          width: contact.isVip ? 1.4 : 1.0,
        ),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.shadowWarm,
            offset: Offset(0, 2),
            blurRadius: AppSize.s8,
          ),
        ],
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: onTap,
          onLongPress: onDelete,
          borderRadius: BorderRadius.circular(AppRadius.r16.r),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p14.w,
              vertical: AppPadding.p12.h,
            ),
            child: Row(
              children: <Widget>[
                // Left Column: Email info & VIP Badge
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      if (contact.isVip)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppPadding.p8.w,
                            vertical: AppPadding.p2.h,
                          ),
                          margin: EdgeInsets.only(bottom: AppMargin.m6.h),
                          decoration: BoxDecoration(
                            color: ColorManager.lightSecondary,
                            borderRadius: BorderRadius.circular(AppRadius.r6.r),
                            border: Border.all(
                              color: ColorManager.secondary.withAlpha(180),
                              width: AppSize.s1,
                            ),
                          ),
                          child: Text(
                            AppStrings.vipClientBadge,
                            style: getBoldStyle(
                              color: ColorManager.secondary,
                              fontSize: FontSize.s10,
                            ),
                          ),
                        )
                      else
                        Text(
                          AppStrings.contactEmail,
                          style: getRegularStyle(
                            color: ColorManager.textTertiary,
                            fontSize: FontSize.s10,
                          ),
                        ),
                      SizedBox(height: AppSize.s2.h),
                      Text(
                        contact.contactEmail.isNotEmpty
                            ? contact.contactEmail
                            : "—",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: getMediumStyle(
                          color: contact.contactEmail.isNotEmpty
                              ? ColorManager.brandGreen
                              : ColorManager.textTertiary,
                          fontSize: FontSize.s11,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: AppSize.s8.w),

                // Middle Column: Contact Name & Phone Number
                Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        contact.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s14,
                        ),
                      ),
                      SizedBox(height: AppSize.s4.h),
                      Text(
                        contact.phoneNumber,
                        textDirection: TextDirection.ltr,
                        style: getRegularStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s12,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: AppSize.s12.w),

                // Right: Circular Avatar with initial letter
                GestureDetector(
                  onTap: onToggleVip,
                  child: Container(
                    width: AppSize.s44.r,
                    height: AppSize.s44.r,
                    decoration: BoxDecoration(
                      color: avatarBg,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: contact.isVip
                            ? ColorManager.secondary
                            : ColorManager.transparent,
                        width: AppSize.s1_5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        initial,
                        style: getBoldStyle(
                          color: avatarTextColor,
                          fontSize: FontSize.s18,
                        ),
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
