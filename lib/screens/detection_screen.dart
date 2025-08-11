import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../providers/detection_provider.dart';
import '../services/auth_service.dart';

import '../utils/constants.dart';
import '../widgets/unified_buttons.dart';
import '../widgets/image_preview.dart';
import '../widgets/animated_background.dart';
import '../widgets/animated_loaders.dart';
import 'login_screen.dart';

/// Main detection screen for image selection and object detection
class DetectionScreen extends StatefulWidget {
  const DetectionScreen({super.key});

  @override
  State<DetectionScreen> createState() => _DetectionScreenState();
}

class _DetectionScreenState extends State<DetectionScreen> {
  final ImagePicker _picker = ImagePicker();
  final AuthService _authService = AuthService();
  bool _isPickingImage = false;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => DetectionProvider(),
      child: AnimatedBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text(
              'Object Detection',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            backgroundColor: AppConstants.primaryColor,
            elevation: 0,
            actions: [
              Consumer<DetectionProvider>(
                builder: (context, provider, child) {
                  return IconButton(
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    onPressed: provider.isLoading
                        ? null
                        : () {
                            provider.clearAll();
                          },
                    tooltip: 'Clear all',
                  );
                },
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                onSelected: (value) {
                  if (value == 'logout') {
                    _handleLogout();
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'logout',
                    child: Row(
                      children: [
                        const Icon(Icons.logout, size: 20),
                        const SizedBox(width: 8),
                        Text('Logout (${_authService.currentUserEmail})'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          body: Consumer<DetectionProvider>(
            builder: (context, provider, child) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Image selection section
                    _buildImageSection(provider),
                    const SizedBox(height: 24),

                    // Action buttons
                    _buildActionButtons(provider),
                    const SizedBox(height: 24),

                    // Loading indicator
                    if (provider.isLoading) _buildLoadingSection(),

                    // Error message
                    if (provider.errorMessage != null)
                      _buildErrorSection(provider.errorMessage!),

                    // Results section
                    if (provider.hasResults) _buildResultsSection(provider),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildImageSection(DetectionProvider provider) {
    return Card(
      elevation: AppConstants.cardElevation,
      color: AppConstants.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Image',
              style: AppConstants.subheadingStyle,
            ),
            const SizedBox(height: 16),
            ImagePreviewWithControls(
              imageFile: provider.selectedImage,
              height: 250,
              isLoading: _isPickingImage,
              onSelectImage: () => _showImageSourceDialog(provider),
              onRemoveImage: () => provider.setSelectedImage(null),
            ),
            if (provider.selectedImage == null) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: AgriButton.outlined(
                      text: 'Camera',
                      icon: Icons.camera_alt,
                      onPressed: () => _pickImage(ImageSource.camera, provider),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AgriButton.outlined(
                      text: 'Gallery',
                      icon: Icons.photo_library,
                      onPressed: () =>
                          _pickImage(ImageSource.gallery, provider),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(DetectionProvider provider) {
    return AgriButton.primary(
      text: 'Analyze Crop',
      icon: Icons.analytics,
      onPressed: provider.selectedImage != null && !provider.isLoading
          ? () => provider.analyzeImage()
          : null,
      isLoading: provider.isLoading,
    );
  }

  Widget _buildLoadingSection() {
    return Card(
      elevation: AppConstants.cardElevation,
      color: AppConstants.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            GrowingPlantLoader(
              size: 60,
              color: AppConstants.primaryColor,
            ),
            const SizedBox(height: 16),
            const Text(
              'Analyzing your crop...',
              style: AppConstants.bodyStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            OrganicDotsLoader(
              color: AppConstants.secondaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorSection(String errorMessage) {
    return Card(
      elevation: AppConstants.cardElevation,
      color: AppConstants.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(
              Icons.error_outline,
              color: AppConstants.errorColor,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Analysis Failed',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    errorMessage,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsSection(DetectionProvider provider) {
    final results = provider.sortedResults;

    return Card(
      elevation: AppConstants.cardElevation,
      color: AppConstants.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.analytics,
                  color: AppConstants.primaryColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Detection Results (${results.length})',
                  style: AppConstants.subheadingStyle,
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: results.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final result = results[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: AppConstants.primaryColor.withOpacity(0.1),
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: AppConstants.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  title: Text(
                    result.name.toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    'Confidence: ${result.confidencePercentage}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getConfidenceColor(result.confidence),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      result.confidencePercentage,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _getConfidenceColor(double confidence) {
    if (confidence >= 0.8) return AppConstants.successColor;
    if (confidence >= 0.6) return Colors.orange;
    return AppConstants.errorColor;
  }

  void _showImageSourceDialog(DetectionProvider provider) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Image Source',
              style: AppConstants.subheadingStyle,
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.camera_alt,
                  color: AppConstants.primaryColor),
              title: const Text('Camera'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera, provider);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library,
                  color: AppConstants.primaryColor),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery, provider);
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(
      ImageSource source, DetectionProvider provider) async {
    if (_isPickingImage) return; // Prevent multiple simultaneous picks

    setState(() {
      _isPickingImage = true;
    });

    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (image != null) {
        // Verify file exists and is readable
        final file = File(image.path);
        if (await file.exists()) {
          final fileSize = await file.length();
          if (fileSize > 0) {
            provider.setSelectedImage(file);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 8),
                      Text('Image loaded successfully'),
                    ],
                  ),
                  backgroundColor: AppConstants.successColor,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          } else {
            throw Exception('Selected file is empty');
          }
        } else {
          throw Exception('Selected file does not exist');
        }
      }
    } catch (e) {
      debugPrint('Image picker error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_outline, color: Colors.white),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Failed to load image: ${e.toString().replaceAll('Exception: ', '')}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            backgroundColor: AppConstants.errorColor,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 4),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPickingImage = false;
        });
      }
    }
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              _authService.logout();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
