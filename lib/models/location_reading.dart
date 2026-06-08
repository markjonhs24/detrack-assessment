import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_reading.freezed.dart';

/// Represents a single location reading with calculated distance
@freezed
class LocationReading with _$LocationReading {
  const factory LocationReading({
    required DateTime timestamp,
    required double latitude,
    required double longitude,
    required double distance,
  }) = _LocationReading;
}
