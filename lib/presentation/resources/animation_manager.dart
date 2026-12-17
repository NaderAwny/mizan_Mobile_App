import 'package:flutter/material.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// Semantic animation durations, curves, and transform/opacity tokens.
abstract final class AppAnimation {
  // Durations
  static const Duration fastTap = AppDuration.d100;
  static const Duration bounceTap = Duration(milliseconds: 140);
  static const Duration pillShift = Duration(milliseconds: 150);
  static const Duration navIndicator = Duration(milliseconds: 180);
  static const Duration standardFade = AppDuration.d200;
  static const Duration insightSwitch = Duration(milliseconds: 250);
  static const Duration balanceUpdate = AppDuration.d300;
  static const Duration sectionExpand = AppDuration.d300;
  static const Duration shakeError = AppDuration.d400;
  static const Duration staggerEntry = Duration(milliseconds: 520);
  static const Duration screenEntrance = Duration(milliseconds: 600);
  static const Duration otpEntrance = Duration(milliseconds: 650);
  static const Duration screenEntranceSlow = Duration(milliseconds: 700);
  static const Duration countUpInitial = Duration(milliseconds: 900);
  static const Duration waveformPulse = Duration(milliseconds: 900);
  static const Duration sparklineReveal = AppDuration.d1000;
  static const Duration micPulse = Duration(milliseconds: 1200);
  static const Duration glowHalfCycle = Duration(milliseconds: 1600);
  static const Duration insightRotateInterval = Duration(seconds: 5);

  // Curves
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeOutCubic = Curves.easeOutCubic;
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve easeInOutCubic = Curves.easeInOutCubic;
  static const Curve easeOutBack = Curves.easeOutBack;
  static const Curve elasticIn = Curves.elasticIn;

  // Scales & Opacities
  static const double tapScalePressed = 0.98;
  static const double navOrbPressed = 0.88;
  static const double navItemPressed = 0.90;
  static const double quickActionPressed = 0.92;
  static const double micPulseMaxScale = 1.25;
  static const double heroGlowMinOpacity = 0.10;
  static const double heroGlowMaxOpacity = 0.28;
  static const double heroGlowStaticOpacity = 0.18;
  static const int heroGlowMaxCycles = 3;
}
