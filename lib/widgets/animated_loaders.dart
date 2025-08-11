import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../utils/constants.dart';
import '../utils/animation_utils.dart';

/// Growing plant loader animation
class GrowingPlantLoader extends StatefulWidget {
  final double size;
  final Color color;
  
  const GrowingPlantLoader({
    super.key,
    this.size = 60,
    this.color = AppConstants.primaryColor,
  });

  @override
  State<GrowingPlantLoader> createState() => _GrowingPlantLoaderState();
}

class _GrowingPlantLoaderState extends State<GrowingPlantLoader>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _growthAnimation;
  late Animation<double> _leafAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _growthAnimation = AnimationUtils.createGrowthAnimation(_controller);
    _leafAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.5, 1.0, curve: AnimationUtils.leafBounceCurve),
    ));
    
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size(widget.size, widget.size),
          painter: GrowingPlantPainter(
            growthProgress: _growthAnimation.value,
            leafProgress: _leafAnimation.value,
            color: widget.color,
          ),
        );
      },
    );
  }
}

class GrowingPlantPainter extends CustomPainter {
  final double growthProgress;
  final double leafProgress;
  final Color color;
  
  GrowingPlantPainter({
    required this.growthProgress,
    required this.leafProgress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height);
    final stemHeight = size.height * 0.7 * growthProgress;
    
    // Draw stem
    canvas.drawLine(
      center,
      Offset(center.dx, center.dy - stemHeight),
      paint,
    );
    
    // Draw leaves if growth is sufficient
    if (growthProgress > 0.3) {
      final leafPaint = Paint()
        ..color = color.withValues(alpha: leafProgress)
        ..style = PaintingStyle.fill;
      
      // Left leaf
      final leftLeafPath = Path();
      leftLeafPath.moveTo(center.dx, center.dy - stemHeight * 0.6);
      leftLeafPath.quadraticBezierTo(
        center.dx - 15 * leafProgress,
        center.dy - stemHeight * 0.7,
        center.dx - 10 * leafProgress,
        center.dy - stemHeight * 0.5,
      );
      leftLeafPath.close();
      canvas.drawPath(leftLeafPath, leafPaint);
      
      // Right leaf
      final rightLeafPath = Path();
      rightLeafPath.moveTo(center.dx, center.dy - stemHeight * 0.4);
      rightLeafPath.quadraticBezierTo(
        center.dx + 15 * leafProgress,
        center.dy - stemHeight * 0.5,
        center.dx + 10 * leafProgress,
        center.dy - stemHeight * 0.3,
      );
      rightLeafPath.close();
      canvas.drawPath(rightLeafPath, leafPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Rotating leaf loader
class RotatingLeafLoader extends StatefulWidget {
  final double size;
  final Color color;
  
  const RotatingLeafLoader({
    super.key,
    this.size = 40,
    this.color = AppConstants.secondaryColor,
  });

  @override
  State<RotatingLeafLoader> createState() => _RotatingLeafLoaderState();
}

class _RotatingLeafLoaderState extends State<RotatingLeafLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _rotationAnimation = AnimationUtils.createRotationAnimation(_controller);
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        return Transform.rotate(
          angle: _rotationAnimation.value,
          child: Icon(
            Icons.eco,
            size: widget.size,
            color: widget.color,
          ),
        );
      },
    );
  }
}

/// Pulsing dots loader with organic timing
class OrganicDotsLoader extends StatefulWidget {
  final Color color;
  final double size;
  
  const OrganicDotsLoader({
    super.key,
    this.color = AppConstants.primaryColor,
    this.size = 8,
  });

  @override
  State<OrganicDotsLoader> createState() => _OrganicDotsLoaderState();
}

class _OrganicDotsLoaderState extends State<OrganicDotsLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final delay = index * 0.2;
            final progress = (_controller.value + delay) % 1.0;
            final scale = 0.5 + 0.5 * math.sin(progress * math.pi);
            
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    color: widget.color.withValues(alpha: scale),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

/// Shimmer loading effect for images
class ShimmerLoader extends StatefulWidget {
  final Widget child;
  final bool isLoading;
  
  const ShimmerLoader({
    super.key,
    required this.child,
    this.isLoading = true,
  });

  @override
  State<ShimmerLoader> createState() => _ShimmerLoaderState();
}

class _ShimmerLoaderState extends State<ShimmerLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _shimmerAnimation = AnimationUtils.createShimmerAnimation(_controller);
    
    if (widget.isLoading) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(ShimmerLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLoading && !oldWidget.isLoading) {
      _controller.repeat();
    } else if (!widget.isLoading && oldWidget.isLoading) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.grey[300]!,
                Colors.grey[100]!,
                Colors.grey[300]!,
              ],
              stops: [
                math.max(0.0, _shimmerAnimation.value - 0.3),
                _shimmerAnimation.value,
                math.min(1.0, _shimmerAnimation.value + 0.3),
              ],
            ).createShader(bounds);
          },
          child: widget.child,
        );
      },
    );
  }
}

/// Progress indicator with growing plant animation
class GrowthProgressIndicator extends StatefulWidget {
  final double progress;
  final Color color;
  final double height;
  
  const GrowthProgressIndicator({
    super.key,
    required this.progress,
    this.color = AppConstants.primaryColor,
    this.height = 8,
  });

  @override
  State<GrowthProgressIndicator> createState() => _GrowthProgressIndicatorState();
}

class _GrowthProgressIndicatorState extends State<GrowthProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: widget.progress,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: AnimationUtils.growthCurve,
    ));
    
    _controller.forward();
  }

  @override
  void didUpdateWidget(GrowthProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _progressAnimation = Tween<double>(
        begin: oldWidget.progress,
        end: widget.progress,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: AnimationUtils.growthCurve,
      ));
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progressAnimation,
      builder: (context, child) {
        return Container(
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.height / 2),
            color: widget.color.withValues(alpha: 0.2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: _progressAnimation.value,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.height / 2),
                gradient: LinearGradient(
                  colors: [
                    widget.color,
                    widget.color.withValues(
                      red: math.min(255, widget.color.red + 30) / 255,
                      green: math.min(255, widget.color.green + 30) / 255,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
