import 'dart:io';
import 'package:flutter/foundation.dart';
import '../models/detection_result.dart';
import '../services/api_service.dart';

/// Provider class for managing detection state using ChangeNotifier
class DetectionProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  File? _selectedImage;
  List<DetectionResult> _detectionResults = [];
  bool _isLoading = false;
  String? _errorMessage;

  /// Currently selected image file
  File? get selectedImage => _selectedImage;

  /// List of detection results from last analysis
  List<DetectionResult> get detectionResults => _detectionResults;

  /// Whether analysis is currently in progress
  bool get isLoading => _isLoading;

  /// Error message if analysis failed
  String? get errorMessage => _errorMessage;

  /// Whether there are any detection results to display
  bool get hasResults => _detectionResults.isNotEmpty;

  /// Set the selected image and clear previous results
  void setSelectedImage(File? image) {
    _selectedImage = image;
    _detectionResults = [];
    _errorMessage = null;
    notifyListeners();
  }

  /// Analyze the selected image using AgriTech API
  Future<void> analyzeImage() async {
    if (_selectedImage == null) {
      _errorMessage = 'No image selected';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    _detectionResults = [];
    notifyListeners();

    try {
      _detectionResults = await _apiService.predictObjects(_selectedImage!);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      _detectionResults = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clear all data and reset state
  void clearAll() {
    _selectedImage = null;
    _detectionResults = [];
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }

  /// Clear only results but keep selected image
  void clearResults() {
    _detectionResults = [];
    _errorMessage = null;
    notifyListeners();
  }

  /// Get detection results sorted by confidence (highest first)
  List<DetectionResult> get sortedResults {
    var results = List<DetectionResult>.from(_detectionResults);
    results.sort((a, b) => b.confidence.compareTo(a.confidence));
    return results;
  }

  /// Get count of detected objects
  int get detectedObjectsCount => _detectionResults.length;

  /// Get highest confidence detection
  DetectionResult? get topDetection {
    if (_detectionResults.isEmpty) return null;
    return sortedResults.first;
  }
}
