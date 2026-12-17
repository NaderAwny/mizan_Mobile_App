import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// _NavBarItem — Standard Navigation Destination inside the Capsule
// ─────────────────────────────────────────────────────────────────────────────
class NavBarItem extends StatefulWidget {
  final int index;
  final int currentIndex;
  final String label;
  final String icon;
  final VoidCallback onTap;

  const NavBarItem({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<NavBarItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bounceController;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: AppAnimation.bounceTap,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: AppAnimation.navItemPressed)
        .animate(
          CurvedAnimation(
            parent: _bounceController,
            curve: AppAnimation.easeInOut,
          ),
        );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (!MediaQuery.disableAnimationsOf(context)) {
      await _bounceController.forward();
      await _bounceController.reverse();
    }
    if (!mounted) return;
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final bool isSelected = widget.index == widget.currentIndex;

    return GestureDetector(
      onTap: _handleTap,
      behavior: HitTestBehavior.opaque,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedContainer(
          duration: AppAnimation.standardFade,
          curve: AppAnimation.easeOutCubic,
          padding: EdgeInsets.symmetric(
            horizontal: isSelected ? AppPadding.p4.w : AppPadding.p2.w,
            vertical: AppPadding.p4.h,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? ColorManager.lightPrimary.withValues(alpha: 0.85)
                : ColorManager.transparent,
            borderRadius: BorderRadius.circular(AppRadius.r14.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              AnimatedSwitcher(
                duration: AppAnimation.navIndicator,
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return ScaleTransition(scale: animation, child: child);
                },
                child: SvgPicture.asset(
                  widget.icon,
                  key: ValueKey<bool>(isSelected),
                  width: AppSize.s20.r,
                  height: AppSize.s20.r,
                  colorFilter: ColorFilter.mode(
                    isSelected
                        ? ColorManager.primary
                        : ColorManager.textTertiary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(height: AppSize.s3.h),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  widget.label,
                  maxLines: 1,
                  softWrap: false,
                  style: isSelected
                      ? getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: FontSize.s11,
                        )
                      : getMediumStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s11,
                        ),
                ),
              ),
              SizedBox(height: AppSize.s2.h),
              AnimatedContainer(
                duration: AppAnimation.navIndicator,
                width: isSelected ? AppSize.s4.r : 0,
                height: isSelected ? AppSize.s4.r : 0,
                decoration: const BoxDecoration(
                  color: ColorManager.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
