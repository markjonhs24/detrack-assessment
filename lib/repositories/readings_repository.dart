import '../models/location_reading.dart';

/// Repository for managing location readings in memory
class ReadingsRepository {
  final List<LocationReading> _readings = [];

  /// Adds a new reading to the repository
  void addReading(LocationReading reading) {
    _readings.add(reading);
  }

  /// Returns all readings in reverse chronological order (latest first)
  List<LocationReading> getAllReadings() {
    return List.unmodifiable(_readings.reversed.toList());
  }

  /// Returns the most recent [count] readings in reverse chronological order (latest first)
  ///
  /// If [count] is null, returns all readings
  /// If [count] exceeds available readings, returns all readings
  List<LocationReading> getFilteredReadings(int? count) {
    if (count == null) {
      return getAllReadings();
    }

    final totalReadings = _readings.length;
    if (count >= totalReadings) {
      return getAllReadings();
    }

    // Return the last N readings in reverse order (latest first)
    return List.unmodifiable(
      _readings.skip(totalReadings - count).toList().reversed.toList(),
    );
  }

  /// Clears all readings from the repository
  void clear() {
    _readings.clear();
  }

  /// Returns the total count of readings
  int get count => _readings.length;
}
