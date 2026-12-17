import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_orb.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// _CenterAssistantOrbItem — Living Animated Sphere for "يا ميزان" in Capsule
// ─────────────────────────────────────────────────────────────────────────────
class CenterAssistantOrbItem extends StatefulWidget {
  final VoidCallback onTap;

  const CenterAssistantOrbItem({super.key, required this.onTap});

  @override
  State<CenterAssistantOrbItem> createState() => _CenterAssistantOrbItemState();
}

class _CenterAssistantOrbItemState extends State<CenterAssistantOrbItem>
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
    _scaleAnim = Tween<double>(begin: 1.0, end: AppAnimation.navOrbPressed)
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
    return GestureDetector(
      onTap: _handleTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(height: AppSize.s1.h),
          // Raised Living Celestial Orb with gentle spring on tap
          ScaleTransition(
            scale: _scaleAnim,
            child: AssistantOrb(
              size: OrbSize.small,
              heroTag: 'assistant_orb',
              diameter: AppSize.s48.r,
            ),
          ),
          SizedBox(height: AppSize.s5.h),
          // Label "يا ميزان"
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              AppStrings.assistantTitle,
              maxLines: 1,
              softWrap: false,
              style: getBoldStyle(
                color: ColorManager.primary,
                fontSize: FontSize.s11,
              ),
            ),
          ),
          SizedBox(height: AppSize.s2.h),
        ],
      ),
    );
  }
}
