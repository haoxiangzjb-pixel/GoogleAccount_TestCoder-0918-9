// Generated Dart file from network data
// Source URL: https://api.example.com/data
// Generated at: 2025-10-20T12:21:38.440770

/// Data fetched from network
class NetworkData {
  static const String sourceUrl = 'https://api.example.com/data';
  static const String generatedAt = '2025-10-20T12:21:38.440770';
  
  /// Raw JSON data
  static const String rawData = '''{
  "status": "success",
  "data": {
    "message": "This is simulated network data",
    "timestamp": "2025-10-20T12:21:38.440656",
    "randomNumber": 893,
    "items": [
      {
        "id": 1,
        "name": "Item 1"
      },
      {
        "id": 2,
        "name": "Item 2"
      }
    ]
  }
}''';
  
  /// Parsed data as Map
  static Map<String, dynamic> getData() {
    return {
  "status": "success",
  "data": {
    "message": "This is simulated network data",
    "timestamp": "2025-10-20T12:21:38.440656",
    "randomNumber": 893,
    "items": [
      {
        "id": 1,
        "name": "Item 1"
      },
      {
        "id": 2,
        "name": "Item 2"
      }
    ]
  }
};
  }
  
  /// Get specific field from data
  static dynamic getField(String key) {
    return getData()[key];
  }
}
