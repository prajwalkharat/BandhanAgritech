import 'dart:io';
import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// Widget for displaying selected/captured image with preview functionality
class ImagePreview extends StatelessWidget {
  final File? imageFile;
  final VoidCallback? onTap;
  final double? height;
  final double? width;
  final bool showBorder;
  final bool isLoading;

  const ImagePreview({
    super.key,
    this.imageFile,
    this.onTap,
    this.height,
    this.width,
    this.showBorder = true,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: height ?? 200,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: showBorder ? AppConstants.primaryColor : AppConstants.backgroundColor,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          boxShadow: showBorder ? [
            BoxShadow(
              color: AppConstants.primaryColor.withValues(alpha: 0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ] : null,
        ),
        child: Container(
          margin: showBorder ? const EdgeInsets.all(2) : null,
          decoration: BoxDecoration(
            color: AppConstants.cardColor,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius - 2),
          ),
          child: isLoading
              ? _buildLoadingIndicator()
              : imageFile != null
                  ? _buildImageContent()
                  : _buildPlaceholder(
                      icon: Icons.eco,
                      text: 'Select crop image',
                      subtitle: 'Camera or Gallery',
                      color: AppConstants.primaryColor,
                    ),
        ),
      ),
    );
  }

  Widget _buildImageContent() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.borderRadius - 2),
      child: Stack(
        children: [
          Image.file(
            imageFile!,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              debugPrint('Image loading error: $error');
              return _buildPlaceholder(
                icon: Icons.broken_image,
                text: 'Failed to load image',
                subtitle: 'Please try again',
                color: AppConstants.errorColor,
              );
            },
            frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
              if (wasSynchronouslyLoaded) return child;
              return AnimatedOpacity(
                opacity: frame == null ? 0 : 1,
                duration: const Duration(milliseconds: 300),
                child: child,
              );
            },
          ),
          // Success indicator overlay
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppConstants.successColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle, color: Colors.white, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Ready',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppConstants.primaryColor),
          strokeWidth: 3,
        ),
        const SizedBox(height: 16),
        Text(
          'Loading image...',
          style: TextStyle(
            fontSize: 16,
            color: AppConstants.primaryColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceholder({
    required IconData icon,
    required String text,
    String? subtitle,
    required Color color,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 48,
            color: color,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          text,
          style: TextStyle(
            fontSize: 18,
            color: color,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 14,
              color: color.withValues(alpha: 0.7),
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}

/// Circular image preview widget for profile pictures or thumbnails
class CircularImagePreview extends StatelessWidget {
  final File? imageFile;
  final VoidCallback? onTap;
  final double radius;
  final Color? backgroundColor;

  const CircularImagePreview({
    super.key,
    this.imageFile,
    this.onTap,
    this.radius = 50,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: radius,
        backgroundColor: backgroundColor ?? AppConstants.backgroundColor,
        backgroundImage: imageFile != null ? FileImage(imageFile!) : null,
        child: imageFile == null
            ? Icon(
                Icons.add_a_photo,
                size: radius * 0.6,
                color: Colors.grey[600],
              )
            : null,
      ),
    );
  }
}

/// Image preview with overlay controls
class ImagePreviewWithControls extends StatelessWidget {
  final File? imageFile;
  final VoidCallback? onSelectImage;
  final VoidCallback? onRemoveImage;
  final double? height;
  final bool isLoading;

  const ImagePreviewWithControls({
    super.key,
    this.imageFile,
    this.onSelectImage,
    this.onRemoveImage,
    this.height,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ImagePreview(
          imageFile: imageFile,
          onTap: onSelectImage,
          height: height,
          isLoading: isLoading,
        ),
        if (imageFile != null && !isLoading)
          Positioned(
            top: 12,
            right: 12,
            child: GestureDetector(
              onTap: onRemoveImage,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppConstants.errorColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
