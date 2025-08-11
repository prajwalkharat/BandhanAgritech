import 'package:flutter/material.dart';
import 'animation_utils.dart';

/// Custom page transitions with agriculture-themed animations
class AgriculturePageTransitions {
  /// Organic slide transition that mimics plant growth
  static PageRouteBuilder<T> organicSlideTransition<T extends Object?>({
    required Widget page,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 600),
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        
        final slideAnimation = Tween(
          begin: begin,
          end: end,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: AnimationUtils.growthCurve,
        ));
        
        final fadeAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
        ));
        
        return SlideTransition(
          position: slideAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: child,
          ),
        );
      },
    );
  }
  
  /// Leaf-like fade and scale transition
  static PageRouteBuilder<T> leafTransition<T extends Object?>({
    required Widget page,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 800),
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final scaleAnimation = Tween<double>(
          begin: 0.8,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: AnimationUtils.leafBounceCurve,
        ));
        
        final fadeAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
        ));
        
        final rotationAnimation = Tween<double>(
          begin: -0.1,
          end: 0.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: AnimationUtils.organicCurve,
        ));
        
        return Transform.rotate(
          angle: rotationAnimation.value,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: child,
            ),
          ),
        );
      },
    );
  }
  
  /// Growing transition that starts from bottom like a plant
  static PageRouteBuilder<T> growthTransition<T extends Object?>({
    required Widget page,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 700),
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slideAnimation = Tween<Offset>(
          begin: const Offset(0.0, 0.3),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: AnimationUtils.growthCurve,
        ));
        
        final scaleAnimation = Tween<double>(
          begin: 0.9,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: const Interval(0.2, 1.0, curve: AnimationUtils.growthCurve),
        ));
        
        final fadeAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
        ));
        
        return SlideTransition(
          position: slideAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: child,
            ),
          ),
        );
      },
    );
  }
  
  /// Breeze-like transition with gentle movement
  static PageRouteBuilder<T> breezeTransition<T extends Object?>({
    required Widget page,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 900),
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final primarySlide = Tween<Offset>(
          begin: const Offset(0.3, 0.0),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: AnimationUtils.breezeCurve,
        ));
        
        final secondarySlide = Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(-0.1, 0.0),
        ).animate(CurvedAnimation(
          parent: secondaryAnimation,
          curve: AnimationUtils.breezeCurve,
        ));
        
        final fadeAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
        ));
        
        return SlideTransition(
          position: primarySlide,
          child: SlideTransition(
            position: secondarySlide,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

/// Extension to easily use agriculture transitions
extension AgricultureNavigator on NavigatorState {
  Future<T?> pushWithGrowth<T extends Object?>(Widget page) {
    return push<T>(AgriculturePageTransitions.growthTransition(page: page));
  }
  
  Future<T?> pushWithLeaf<T extends Object?>(Widget page) {
    return push<T>(AgriculturePageTransitions.leafTransition(page: page));
  }
  
  Future<T?> pushWithBreeze<T extends Object?>(Widget page) {
    return push<T>(AgriculturePageTransitions.breezeTransition(page: page));
  }
  
  Future<T?> pushWithOrganicSlide<T extends Object?>(Widget page) {
    return push<T>(AgriculturePageTransitions.organicSlideTransition(page: page));
  }
}

/// Staggered animation widget for list items
class StaggeredListAnimation extends StatefulWidget {
  final List<Widget> children;
  final Duration delay;
  final Duration itemDelay;
  
  const StaggeredListAnimation({
    super.key,
    required this.children,
    this.delay = const Duration(milliseconds: 100),
    this.itemDelay = const Duration(milliseconds: 150),
  });

  @override
  State<StaggeredListAnimation> createState() => _StaggeredListAnimationState();
}

class _StaggeredListAnimationState extends State<StaggeredListAnimation>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _fadeAnimations;
  late List<Animation<Offset>> _slideAnimations;

  @override
  void initState() {
    super.initState();
    
    _controllers = List.generate(
      widget.children.length,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 600),
        vsync: this,
      ),
    );
    
    _fadeAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ));
    }).toList();
    
    _slideAnimations = _controllers.map((controller) {
      return Tween<Offset>(
        begin: const Offset(0.0, 0.3),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: AnimationUtils.growthCurve,
      ));
    }).toList();
    
    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(widget.delay);
    
    for (int i = 0; i < _controllers.length; i++) {
      _controllers[i].forward();
      if (i < _controllers.length - 1) {
        await Future.delayed(widget.itemDelay);
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.children.length, (index) {
        return AnimatedBuilder(
          animation: _controllers[index],
          builder: (context, child) {
            return SlideTransition(
              position: _slideAnimations[index],
              child: FadeTransition(
                opacity: _fadeAnimations[index],
                child: widget.children[index],
              ),
            );
          },
        );
      }),
    );
  }
}
