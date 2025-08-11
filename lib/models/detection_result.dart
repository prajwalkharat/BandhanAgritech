/// Model class representing a single object detection result
class DetectionResult {
  final String name;
  final double confidence;

  DetectionResult({
    required this.name,
    required this.confidence,
  });

  /// Creates a DetectionResult from JSON response
  factory DetectionResult.fromJson(Map<String, dynamic> json) {
    return DetectionResult(
      name: json['name'] as String,
      confidence: (json['confidence'] as num).toDouble(),
    );
  }

  /// Converts DetectionResult to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'confidence': confidence,
    };
  }

  /// Returns confidence as percentage string
  String get confidencePercentage =>
      '${(confidence * 100).toStringAsFixed(1)}%';

  /// Returns a formatted display string
  String get displayText => '$name ($confidencePercentage)';

  @override
  String toString() {
    return 'DetectionResult(name: $name, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DetectionResult &&
        other.name == name &&
        other.confidence == confidence;
  }

  @override
  int get hashCode => name.hashCode ^ confidence.hashCode;
}
