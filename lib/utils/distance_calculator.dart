import 'dart:math' as math;

/// Utility class for calculating distances using the Haversine formula
class DistanceCalculator {
  /// Earth's radius in kilometers
  static const double _earthRadiusKm = 6371.0;

  /// Calculates the distance between two coordinates using the Haversine formula
  ///
  /// Parameters:
  /// - [lat1]: Latitude of first point in degrees
  /// - [lon1]: Longitude of first point in degrees
  /// - [lat2]: Latitude of second point in degrees
  /// - [lon2]: Longitude of second point in degrees
  ///
  /// Returns: Distance in kilometers
  static double calculateDistance({
    required double lat1,
    required double lon1,
    required double lat2,
    required double lon2,
  }) {
    // Convert degrees to radians
    final lat1Rad = _degreesToRadians(lat1);
    final lon1Rad = _degreesToRadians(lon1);
    final lat2Rad = _degreesToRadians(lat2);
    final lon2Rad = _degreesToRadians(lon2);

    // Calculate differences
    final dLat = lat2Rad - lat1Rad;
    final dLon = lon2Rad - lon1Rad;

    // Haversine formula
    final a = math.pow(math.sin(dLat / 2), 2) +
        math.cos(lat1Rad) * math.cos(lat2Rad) * math.pow(math.sin(dLon / 2), 2);

    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));

    // Calculate distance
    final distance = _earthRadiusKm * c;

    return distance;
  }

  /// Converts degrees to radians
  static double _degreesToRadians(double degrees) {
    return degrees * math.pi / 180;
  }

  /// Converts kilometers to meters
  static double kilometersToMeters(double kilometers) {
    return kilometers * 1000;
  }
}
