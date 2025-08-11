import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/constants.dart';

/// Professional button with clean design
class ProfessionalButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;
  final double? width;
  final double height;

  const ProfessionalButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.width,
    this.height = AppConstants.buttonHeight,
  });

  @override
  State<ProfessionalButton> createState() => _ProfessionalButtonState();
}

class _ProfessionalButtonState extends State<ProfessionalButton> {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      setState(() {
        _isPressed = true;
      });
      HapticFeedback.lightImpact();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() {
      _isPressed = false;
    });
  }

  void _handleTapCancel() {
    setState(() {
      _isPressed = false;
    });
  }

  void _handleTap() {
    if (widget.onPressed != null && !widget.isLoading) {
      widget.onPressed!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.backgroundColor ?? AppConstants.primaryColor;
    final textColor = widget.textColor ?? Colors.white;
    
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: _handleTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: widget.width ?? double.infinity,
        height: widget.height,
        decoration: BoxDecoration(
          color: _isPressed 
              ? backgroundColor.withValues(alpha: 0.8)
              : backgroundColor,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          boxShadow: _isPressed 
              ? [
                  BoxShadow(
                    color: backgroundColor.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [
                  BoxShadow(
                    color: backgroundColor.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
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
                    Icon(
                      widget.icon,
                      color: textColor,
                      size: 20,
                    ),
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
  }
}

/// Professional floating action button
class ProfessionalFloatingButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;

  const ProfessionalFloatingButton({
    super.key,
    this.onPressed,
    required this.icon,
    this.backgroundColor,
    this.iconColor,
    this.size = 56.0,
  });

  @override
  State<ProfessionalFloatingButton> createState() => _ProfessionalFloatingButtonState();
}

class _ProfessionalFloatingButtonState extends State<ProfessionalFloatingButton> {
  bool _isPressed = false;

  void _handleTap() {
    if (widget.onPressed != null) {
      setState(() {
        _isPressed = true;
      });
      HapticFeedback.lightImpact();
      widget.onPressed!();
      
      Future.delayed(const Duration(milliseconds: 150), () {
        if (mounted) {
          setState(() {
            _isPressed = false;
          });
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
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: _isPressed 
              ? backgroundColor.withValues(alpha: 0.8)
              : backgroundColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: backgroundColor.withValues(alpha: 0.3),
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
  }
}

/// Professional icon button
class ProfessionalIconButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;
  final String? tooltip;

  const ProfessionalIconButton({
    super.key,
    this.onPressed,
    required this.icon,
    this.backgroundColor,
    this.iconColor,
    this.size = 40.0,
    this.tooltip,
  });

  @override
  State<ProfessionalIconButton> createState() => _ProfessionalIconButtonState();
}

class _ProfessionalIconButtonState extends State<ProfessionalIconButton> {
  bool _isPressed = false;

  void _handleTap() {
    if (widget.onPressed != null) {
      setState(() {
        _isPressed = true;
      });
      HapticFeedback.lightImpact();
      widget.onPressed!();
      
      Future.delayed(const Duration(milliseconds: 150), () {
        if (mounted) {
          setState(() {
            _isPressed = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.backgroundColor ?? AppConstants.secondaryColor;
    final iconColor = widget.iconColor ?? Colors.white;

    Widget button = GestureDetector(
      onTap: _handleTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: _isPressed 
              ? backgroundColor.withValues(alpha: 0.8)
              : backgroundColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: backgroundColor.withValues(alpha: 0.2),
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

    if (widget.tooltip != null) {
      return Tooltip(
        message: widget.tooltip!,
        child: button,
      );
    }

    return button;
  }
}

/// Professional toggle button
class ProfessionalToggleButton extends StatefulWidget {
  final bool isSelected;
  final ValueChanged<bool>? onChanged;
  final String text;
  final IconData? icon;
  final Color? selectedColor;
  final Color? unselectedColor;
  final double? width;
  final double height;

  const ProfessionalToggleButton({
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
  State<ProfessionalToggleButton> createState() => _ProfessionalToggleButtonState();
}

class _ProfessionalToggleButtonState extends State<ProfessionalToggleButton> {
  void _handleTap() {
    if (widget.onChanged != null) {
      HapticFeedback.lightImpact();
      widget.onChanged!(!widget.isSelected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedColor = widget.selectedColor ?? AppConstants.accentColor;
    final unselectedColor = widget.unselectedColor ?? AppConstants.secondaryColor;
    final backgroundColor = widget.isSelected ? selectedColor : unselectedColor;
    final textColor = Colors.white;

    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: widget.width ?? double.infinity,
        height: widget.height,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          boxShadow: [
            BoxShadow(
              color: backgroundColor.withValues(alpha: 0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              Icon(
                widget.icon,
                color: textColor,
                size: 20,
              ),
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
  }
}
