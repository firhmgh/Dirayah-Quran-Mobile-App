class QiblaDirection {
  final double latitude;
  final double longitude;
  final double direction; 

  QiblaDirection({
    required this.latitude,
    required this.longitude,
    required this.direction,
  });

  factory QiblaDirection.fromMap(Map<String, dynamic> map) {
    final data = map['data'] is Map<String, dynamic> ? map['data'] : map;

    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return QiblaDirection(
      latitude: parseDouble(data['latitude']),
      longitude: parseDouble(data['longitude']),
      direction: parseDouble(data['direction']),
    );
  }

  @override
  String toString() =>
      'QiblaDirection(latitude: $latitude, longitude: $longitude, direction: $direction)';
}
