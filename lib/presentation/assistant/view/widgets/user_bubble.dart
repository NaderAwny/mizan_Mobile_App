import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// UserBubble — Chat bubble for user messages (Right-aligned in RTL)
/// ─────────────────────────────────────────────────────────────────────────────
class UserBubble extends StatelessWidget {
  static final intl.DateFormat _timeFormat = intl.DateFormat('hh:mm a', 'ar');

  final ChatMessage message;
  final VoidCallback? onRetry;

  const UserBubble({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final String timeStr = _timeFormat.format(message.timestamp);

    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Container(
        margin: EdgeInsets.only(
          top: AppMargin.m6.h,
          bottom: AppMargin.m6.h,
          right: AppMargin.m16.w,
          left: AppMargin.m60.w,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppPadding.p16.w,
                vertical: AppPadding.p12.h,
              ),
              decoration: BoxDecoration(
                color: message.isFailed
                    ? ColorManager.lightError
                    : ColorManager.primary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.r18.r),
                  topRight: Radius.circular(AppRadius.r4.r),
                  bottomLeft: Radius.circular(AppRadius.r18.r),
                  bottomRight: Radius.circular(AppRadius.r18.r),
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: ColorManager.primary.withValues(alpha: 0.15),
                    blurRadius: AppSize.s8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                message.text,
                style: getMediumStyle(
                  color: message.isFailed
                      ? ColorManager.error
                      : ColorManager.white,
                  fontSize: FontSize.s14,
                ),
              ),
            ),
            SizedBox(height: AppSize.s3.h),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (message.isFailed) ...<Widget>[
                  GestureDetector(
                    onTap: onRetry,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.refresh_rounded,
                          size: AppSize.s13.r,
                          color: ColorManager.error,
                        ),
                        SizedBox(width: AppSize.s3.w),
                        Text(
                          AppStrings.userBubbleText1,
                          style: getBoldStyle(
                            color: ColorManager.error,
                            fontSize: FontSize.s10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: AppSize.s8.w),
                ],
                Text(
                  timeStr,
                  style: getRegularStyle(
                    color: ColorManager.textTertiary,
                    fontSize: FontSize.s10,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
