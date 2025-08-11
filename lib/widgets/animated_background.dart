import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// Professional static background with clean design
class AnimatedBackground extends StatelessWidget {
  final Widget child;
  final bool showFloatingElements;
  
  const AnimatedBackground({
    super.key,
    required this.child,
    this.showFloatingElements = false, // Disabled for professional look
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppConstants.backgroundColor,
      ),
      child: child,
    );
  }
}
