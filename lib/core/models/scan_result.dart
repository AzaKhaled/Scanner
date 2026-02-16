class ImageAnalysisResult {
  final String appName;
  final String description;
  final ScanType type;
  final String link;

  ImageAnalysisResult({
    required this.appName,
    required this.description,
    required this.type,
    required this.link,
  });

  factory ImageAnalysisResult.fromJson(Map<String, dynamic> json) {
    final rawType = (json['type'] ?? '').toString().toLowerCase();

    ScanType parsedType;
    if (rawType.contains('web')) {
      parsedType = ScanType.website;
    } else if (rawType.contains('app')) {
      parsedType = ScanType.app;
    } else {
      parsedType = ScanType.unknown;
    }

    return ImageAnalysisResult(
      appName: json['app_name'] ?? 'Unknown',
      description: json['description'] ?? '',
      type: parsedType,
      link: json['link'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'app_name': appName,
      'description': description,
      'type': type.toString(),
      'link': link,
    };
  }
}

enum ScanType {
  app,
  website,
  unknown
  ;

  String get displayName {
    switch (this) {
      case ScanType.app:
        return 'App';
      case ScanType.website:
        return 'Website';
      case ScanType.unknown:
        return 'Unknown';
    }
  }
}

class Scan {
  final String id;
  final ImageAnalysisResult details;
  final DateTime timestamp;
  final String imagePath;
  final ScanType type;

  Scan({
    required this.id,
    required this.details,
    required this.timestamp,
    required this.imagePath,
    required this.type,
  });

  factory Scan.fromJson(Map<String, dynamic> json) {
    return Scan(
      id: json['id'],
      details: ImageAnalysisResult.fromJson(json['details']),
      timestamp: DateTime.parse(json['timestamp']),
      imagePath: json['imagePath'],
      type: ScanType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => ScanType.unknown,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'details': details.toJson(),
      'timestamp': timestamp.toIso8601String(),
      'imagePath': imagePath,
      'type': type.toString(),
    };
  }
}
