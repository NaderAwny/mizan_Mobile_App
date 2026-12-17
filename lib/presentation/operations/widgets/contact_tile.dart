import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class ContactTile extends StatelessWidget {
  final Contact contact;
  final bool isSelected;
  final VoidCallback onTap;

  const ContactTile({
    super.key,
    required this.contact,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? ColorManager.lightPrimary : ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r12.r),
        border: Border.all(
          color: isSelected ? ColorManager.primary : ColorManager.border,
          width: isSelected ? 1.5 : 1.0,
        ),
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.r12.r),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p14.w,
              vertical: AppPadding.p10.h,
            ),
            child: Row(
              children: <Widget>[
                // Avatar circle
                Container(
                  width: AppSize.s38.r,
                  height: AppSize.s38.r,
                  decoration: BoxDecoration(
                    color: contact.isVip
                        ? ColorManager.lightSecondary
                        : ColorManager.surfaceVariant,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      contact.name.isNotEmpty
                          ? contact.name.trim().characters.first
                          : "?",
                      style: getBoldStyle(
                        color: contact.isVip
                            ? ColorManager.darkSecondary
                            : ColorManager.primary,
                        fontSize: FontSize.s16,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSize.s12.w),
                // Name & phone
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              contact.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: getBoldStyle(
                                color: ColorManager.textPrimary,
                                fontSize: FontSize.s14,
                              ),
                            ),
                          ),
                          if (contact.isVip) ...<Widget>[
                            SizedBox(width: AppSize.s6.w),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppPadding.p6.w,
                                vertical: AppPadding.p2.h,
                              ),
                              decoration: BoxDecoration(
                                color: ColorManager.lightSecondary,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r4.r,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  SvgPicture.asset(
                                    IconAssets.star,
                                    width: AppSize.s10.r,
                                    height: AppSize.s10.r,
                                    colorFilter: const ColorFilter.mode(
                                      ColorManager.secondary,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: AppSize.s2.w),
                                  Text(
                                    "VIP",
                                    style: getBoldStyle(
                                      color: ColorManager.darkSecondary,
                                      fontSize: FontSize.s9,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (contact.phoneNumber.isNotEmpty) ...<Widget>[
                        SizedBox(height: AppSize.s2.h),
                        Text(
                          contact.phoneNumber,
                          textDirection: TextDirection.ltr,
                          style: getRegularStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s11,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                // Selected indicator
                if (isSelected)
                  Container(
                    width: AppSize.s22.r,
                    height: AppSize.s22.r,
                    decoration: const BoxDecoration(
                      color: ColorManager.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.check_rounded,
                        color: ColorManager.white,
                        size: AppSize.s14.r,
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
