import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/detection_result.dart';
import '../utils/constants.dart';

/// Service class for handling API communication with AgriTech backend
class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  /// Send image to AgriTech backend for object detection
  /// Returns list of DetectionResult objects
  Future<List<DetectionResult>> predictObjects(File imageFile) async {
    try {
      // Create multipart request
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(AppConstants.fullApiUrl),
      );

      // Add image file to request
      var multipartFile = await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
      );
      request.files.add(multipartFile);

      // Add headers
      request.headers.addAll({
        'Content-Type': 'multipart/form-data',
        'Accept': 'application/json',
      });

      // Send request
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      // Check response status
      if (response.statusCode == 200) {
        // Parse JSON response
        var jsonData = json.decode(response.body);
        
        // Handle both array and object responses
        List<dynamic> detectionList;
        if (jsonData is List) {
          detectionList = jsonData;
        } else if (jsonData is Map && jsonData.containsKey('detections')) {
          detectionList = jsonData['detections'];
        } else {
          throw Exception('Unexpected response format');
        }

        // Convert to DetectionResult objects
        return detectionList
            .map((item) => DetectionResult.fromJson(item))
            .toList();
      } else {
        throw Exception('API request failed with status: ${response.statusCode}');
      }
    } catch (e) {
      // For demo purposes, return mock data if API fails
      if (e is SocketException || e.toString().contains('Failed host lookup')) {
        return _getMockDetectionResults();
      }
      throw Exception('Failed to analyze image: $e');
    }
  }

  /// Returns mock detection results for testing when API is not available
  List<DetectionResult> _getMockDetectionResults() {
    return [
      DetectionResult(name: 'person', confidence: 0.87),
      DetectionResult(name: 'car', confidence: 0.92),
      DetectionResult(name: 'bicycle', confidence: 0.76),
      DetectionResult(name: 'dog', confidence: 0.83),
    ];
  }

  /// Test API connectivity
  Future<bool> testConnection() async {
    try {
      var response = await http.get(
        Uri.parse(AppConstants.baseUrl),
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 5));
      
      return response.statusCode < 500;
    } catch (e) {
      return false;
    }
  }
}
