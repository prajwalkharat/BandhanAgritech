import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Utility class for agriculture-themed animations
class AnimationUtils {
  /// Custom curve that mimics natural growth (slow start, fast middle, slow end)
  static const Curve growthCurve = Cubic(0.25, 0.46, 0.45, 0.94);
  
  /// Gentle breeze-like curve for subtle movements
  static const Curve breezeCurve = Cubic(0.4, 0.0, 0.2, 1.0);
  
  /// Bouncy curve for playful interactions
  static const Curve leafBounceCurve = Cubic(0.68, -0.55, 0.265, 1.55);
  
  /// Smooth organic curve for transitions
  static const Curve organicCurve = Cubic(0.23, 1, 0.32, 1);
  
  /// Create a staggered animation controller for multiple elements
  static AnimationController createStaggeredController({
    required TickerProvider vsync,
    Duration duration = const Duration(milliseconds: 1200),
  }) {
    return AnimationController(
      duration: duration,
      vsync: vsync,
    );
  }
  
  /// Create a breathing animation (for subtle background effects)
  static Animation<double> createBreathingAnimation(AnimationController controller) {
    return Tween<double>(
      begin: 0.95,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    ));
  }
  
  /// Create a gentle floating animation
  static Animation<double> createFloatingAnimation(AnimationController controller) {
    return Tween<double>(
      begin: -5.0,
      end: 5.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: breezeCurve,
    ));
  }
  
  /// Create a growing animation (for plant-like effects)
  static Animation<double> createGrowthAnimation(AnimationController controller) {
    return Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: growthCurve,
    ));
  }
  
  /// Create a shimmer animation for loading states
  static Animation<double> createShimmerAnimation(AnimationController controller) {
    return Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    ));
  }
  
  /// Create a rotation animation for sun/leaf effects
  static Animation<double> createRotationAnimation(AnimationController controller) {
    return Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.linear,
    ));
  }
  
  /// Create a pulsing animation for attention-grabbing elements
  static Animation<double> createPulseAnimation(AnimationController controller) {
    return Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.elasticOut,
    ));
  }
  
  /// Create a wave animation for flowing effects
  static Animation<double> createWaveAnimation(
    AnimationController controller,
    double phase,
  ) {
    return Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: SineCurve(phase: phase),
    ));
  }
}

/// Custom curve that creates a sine wave pattern
class SineCurve extends Curve {
  final double phase;
  
  const SineCurve({this.phase = 0.0});
  
  @override
  double transform(double t) {
    return math.sin((t + phase) * 2 * math.pi) * 0.5 + 0.5;
  }
}

/// Custom curve for organic, plant-like movements
class OrganicCurve extends Curve {
  const OrganicCurve();
  
  @override
  double transform(double t) {
    // Creates a smooth, natural curve similar to plant growth
    return t * t * (3.0 - 2.0 * t);
  }
}

/// Animation intervals for staggered animations
class AnimationIntervals {
  static const Interval fadeIn = Interval(0.0, 0.6, curve: Curves.easeOut);
  static const Interval slideUp = Interval(0.2, 0.8, curve: AnimationUtils.growthCurve);
  static const Interval scaleIn = Interval(0.4, 1.0, curve: AnimationUtils.leafBounceCurve);
  static const Interval shimmer = Interval(0.0, 1.0, curve: Curves.easeInOut);
}
