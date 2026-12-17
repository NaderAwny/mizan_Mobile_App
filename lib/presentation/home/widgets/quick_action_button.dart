import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class QuickActionButton extends StatefulWidget {
  final String label;
  final String icon;
  final Color bgColor;
  final Color accentColor;
  final VoidCallback onTap;

  const QuickActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.accentColor,
    required this.onTap,
  });

  @override
  State<QuickActionButton> createState() => _QuickActionButtonState();
}

class _QuickActionButtonState extends State<QuickActionButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: AppAnimation.fastTap,
    );
    _scaleAnimation =
        Tween<double>(begin: 1.0, end: AppAnimation.quickActionPressed).animate(
          CurvedAnimation(
            parent: _scaleController,
            curve: AppAnimation.easeInOut,
          ),
        );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (!MediaQuery.disableAnimationsOf(context)) {
      _scaleController.forward();
    }
  }

  void _onTapUp(TapUpDetails details) {
    if (_scaleController.value > 0) {
      _scaleController.reverse();
    }
    widget.onTap();
  }

  void _onTapCancel() {
    if (_scaleController.value > 0) {
      _scaleController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.p4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: double.infinity,
                height: AppSize.s64.h,
                decoration: BoxDecoration(
                  color: widget.bgColor,
                  borderRadius: BorderRadius.circular(AppRadius.r18.r),
                  border: Border.all(
                    color: widget.accentColor.withAlpha(35),
                    width: AppSize.s1,
                  ),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: widget.accentColor.withAlpha(20),
                      blurRadius: AppSize.s10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: SvgPicture.asset(
                    widget.icon,
                    width: AppSize.s26.r,
                    height: AppSize.s26.r,
                    colorFilter: ColorFilter.mode(
                      widget.accentColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSize.s8.h),
              Text(
                widget.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
