import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/constants.dart';

/// Unified button component with press animations, loading states, and agriculture theme
class AgriButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;
  final double? width;
  final double height;
  final bool outlined;
  final bool useGradient;

  const AgriButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.width,
    this.height = AppConstants.buttonHeight,
    this.outlined = false,
    this.useGradient = false,
  });

  /// Primary button with green background
  const AgriButton.primary({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = AppConstants.buttonHeight,
  })  : backgroundColor = AppConstants.primaryColor,
        textColor = Colors.white,
        outlined = false,
        useGradient = false;

  /// Secondary button with light green background
  const AgriButton.secondary({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = AppConstants.buttonHeight,
  })  : backgroundColor = AppConstants.secondaryColor,
        textColor = Colors.white,
        outlined = false,
        useGradient = false;

  /// Accent button with yellow background
  const AgriButton.accent({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = AppConstants.buttonHeight,
  })  : backgroundColor = AppConstants.accentColor,
        textColor = AppConstants.textPrimary,
        outlined = false,
        useGradient = false;

  /// Outlined button variant
  const AgriButton.outlined({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = AppConstants.buttonHeight,
    this.backgroundColor,
  })  : textColor = null,
        outlined = true,
        useGradient = false;

  /// Gradient button variant
  const AgriButton.gradient({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = AppConstants.buttonHeight,
  })  : backgroundColor = null,
        textColor = Colors.white,
        outlined = false,
        useGradient = true;

  @override
  State<AgriButton> createState() => _AgriButtonState();
}

class _AgriButtonState extends State<AgriButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      setState(() => _isPressed = true);
      _animationController.forward();
      HapticFeedback.lightImpact();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    _resetPress();
  }

  void _handleTapCancel() {
    _resetPress();
  }

  void _resetPress() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  void _handleTap() {
    if (widget.onPressed != null && !widget.isLoading) {
      widget.onPressed!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.outlined
        ? Colors.transparent
        : widget.backgroundColor ?? AppConstants.primaryColor;
    final textColor = widget.outlined
        ? (widget.backgroundColor ?? AppConstants.primaryColor)
        : (widget.textColor ?? Colors.white);

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: widget.width ?? double.infinity,
              height: widget.height,
              decoration: BoxDecoration(
                gradient:
                    widget.useGradient ? AppConstants.primaryGradient : null,
                color: widget.useGradient
                    ? null
                    : (_isPressed
                        ? backgroundColor.withOpacity(0.8)
                        : backgroundColor),
                border: widget.outlined
                    ? Border.all(
                        color:
                            widget.backgroundColor ?? AppConstants.primaryColor,
                        width: 2,
                      )
                    : null,
                borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                boxShadow: widget.outlined
                    ? null
                    : [
                        BoxShadow(
                          color: (widget.useGradient
                                  ? AppConstants.primaryColor
                                  : backgroundColor)
                              .withOpacity(_isPressed ? 0.2 : 0.3),
                          blurRadius: _isPressed ? 4 : 8,
                          offset: Offset(0, _isPressed ? 2 : 4),
                        ),
                      ],
              ),
              child: widget.isLoading
                  ? Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(textColor),
                        ),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget.icon != null) ...[
                          Icon(widget.icon, color: textColor, size: 20),
                          const SizedBox(width: 8),
                        ],
                        Text(
                          widget.text,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

/// Unified floating action button with agriculture theme
class AgriFloatingButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;
  final bool useGradient;

  const AgriFloatingButton({
    super.key,
    this.onPressed,
    required this.icon,
    this.backgroundColor,
    this.iconColor,
    this.size = 56.0,
    this.useGradient = false,
  });

  const AgriFloatingButton.primary({
    super.key,
    this.onPressed,
    required this.icon,
    this.size = 56.0,
  })  : backgroundColor = AppConstants.primaryColor,
        iconColor = Colors.white,
        useGradient = false;

  const AgriFloatingButton.accent({
    super.key,
    this.onPressed,
    required this.icon,
    this.size = 56.0,
  })  : backgroundColor = AppConstants.accentColor,
        iconColor = AppConstants.textPrimary,
        useGradient = false;

  const AgriFloatingButton.gradient({
    super.key,
    this.onPressed,
    required this.icon,
    this.size = 56.0,
  })  : backgroundColor = null,
        iconColor = Colors.white,
        useGradient = true;

  @override
  State<AgriFloatingButton> createState() => _AgriFloatingButtonState();
}

class _AgriFloatingButtonState extends State<AgriFloatingButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.9,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.onPressed != null) {
      setState(() => _isPressed = true);
      _animationController.forward();
      HapticFeedback.lightImpact();
      widget.onPressed!();

      Future.delayed(const Duration(milliseconds: 150), () {
        if (mounted) {
          setState(() => _isPressed = false);
          _animationController.reverse();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.backgroundColor ?? AppConstants.accentColor;
    final iconColor = widget.iconColor ?? Colors.white;

    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                gradient:
                    widget.useGradient ? AppConstants.accentGradient : null,
                color: widget.useGradient
                    ? null
                    : (_isPressed
                        ? backgroundColor.withOpacity(0.8)
                        : backgroundColor),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: (widget.useGradient
                            ? AppConstants.accentColor
                            : backgroundColor)
                        .withOpacity(0.3),
                    blurRadius: _isPressed ? 4 : 8,
                    offset: Offset(0, _isPressed ? 2 : 4),
                  ),
                ],
              ),
              child: Icon(
                widget.icon,
                color: iconColor,
                size: widget.size * 0.4,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Unified icon button with agriculture theme
class AgriIconButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;
  final String? tooltip;

  const AgriIconButton({
    super.key,
    this.onPressed,
    required this.icon,
    this.backgroundColor,
    this.iconColor,
    this.size = 40.0,
    this.tooltip,
  });

  const AgriIconButton.primary({
    super.key,
    this.onPressed,
    required this.icon,
    this.size = 40.0,
    this.tooltip,
  })  : backgroundColor = AppConstants.primaryColor,
        iconColor = Colors.white;

  const AgriIconButton.secondary({
    super.key,
    this.onPressed,
    required this.icon,
    this.size = 40.0,
    this.tooltip,
  })  : backgroundColor = AppConstants.secondaryColor,
        iconColor = Colors.white;

  @override
  State<AgriIconButton> createState() => _AgriIconButtonState();
}

class _AgriIconButtonState extends State<AgriIconButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.9,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.onPressed != null) {
      setState(() => _isPressed = true);
      _animationController.forward();
      HapticFeedback.lightImpact();
      widget.onPressed!();

      Future.delayed(const Duration(milliseconds: 150), () {
        if (mounted) {
          setState(() => _isPressed = false);
          _animationController.reverse();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor =
        widget.backgroundColor ?? AppConstants.secondaryColor;
    final iconColor = widget.iconColor ?? Colors.white;

    Widget button = GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: _isPressed
                    ? backgroundColor.withOpacity(0.8)
                    : backgroundColor,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: backgroundColor.withOpacity(0.2),
                    blurRadius: _isPressed ? 2 : 4,
                    offset: Offset(0, _isPressed ? 1 : 2),
                  ),
                ],
              ),
              child: Icon(
                widget.icon,
                color: iconColor,
                size: widget.size * 0.5,
              ),
            ),
          );
        },
      ),
    );

    return widget.tooltip != null
        ? Tooltip(message: widget.tooltip!, child: button)
        : button;
  }
}

/// Unified toggle button with agriculture theme
class AgriToggleButton extends StatefulWidget {
  final bool isSelected;
  final ValueChanged<bool>? onChanged;
  final String text;
  final IconData? icon;
  final Color? selectedColor;
  final Color? unselectedColor;
  final double? width;
  final double height;

  const AgriToggleButton({
    super.key,
    required this.isSelected,
    this.onChanged,
    required this.text,
    this.icon,
    this.selectedColor,
    this.unselectedColor,
    this.width,
    this.height = AppConstants.buttonHeight,
  });

  @override
  State<AgriToggleButton> createState() => _AgriToggleButtonState();
}

class _AgriToggleButtonState extends State<AgriToggleButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.onChanged != null) {
      _animationController.forward().then((_) {
        _animationController.reverse();
      });
      HapticFeedback.lightImpact();
      widget.onChanged!(!widget.isSelected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedColor = widget.selectedColor ?? AppConstants.accentColor;
    final unselectedColor =
        widget.unselectedColor ?? AppConstants.secondaryColor;
    final backgroundColor = widget.isSelected ? selectedColor : unselectedColor;
    const textColor = Colors.white;

    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: widget.width ?? double.infinity,
              height: widget.height,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                boxShadow: [
                  BoxShadow(
                    color: backgroundColor.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.icon != null) ...[
                    Icon(widget.icon, color: textColor, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    widget.text,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
