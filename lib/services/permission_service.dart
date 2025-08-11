import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';

/// Service for handling app permissions
class PermissionService {
  /// Check and request camera permission
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.status;
    
    if (status.isGranted) {
      return true;
    }
    
    if (status.isDenied) {
      final result = await Permission.camera.request();
      return result.isGranted;
    }
    
    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }
    
    return false;
  }
  
  /// Check and request storage/photos permission
  static Future<bool> requestStoragePermission() async {
    // For Android 13+ (API 33+), use photos permission
    Permission permission = Permission.photos;
    
    // Fallback to storage permission for older Android versions
    try {
      final status = await permission.status;
      // If photos permission is not available, use storage
      if (status == PermissionStatus.denied && permission == Permission.photos) {
        permission = Permission.storage;
      }
    } catch (e) {
      permission = Permission.storage;
    }
    
    final status = await permission.status;
    
    if (status.isGranted) {
      return true;
    }
    
    if (status.isDenied) {
      final result = await permission.request();
      return result.isGranted;
    }
    
    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }
    
    return false;
  }
  
  /// Show permission denied dialog
  static void showPermissionDeniedDialog(
    BuildContext context,
    String permissionType,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning_amber, color: Colors.orange),
            SizedBox(width: 8),
            Text('Permission Required'),
          ],
        ),
        content: Text(
          'This app needs $permissionType permission to function properly. '
          'Please grant the permission in app settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text('Open Settings'),
          ),
        ],
      ),
    );
  }
  
  /// Check if all required permissions are granted
  static Future<Map<String, bool>> checkAllPermissions() async {
    final cameraStatus = await Permission.camera.status;
    
    // Try photos permission first, fallback to storage
    PermissionStatus storageStatus;
    try {
      storageStatus = await Permission.photos.status;
    } catch (e) {
      storageStatus = await Permission.storage.status;
    }
    
    return {
      'camera': cameraStatus.isGranted,
      'storage': storageStatus.isGranted,
    };
  }
}
