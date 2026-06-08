import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/location_reading.dart';
import '../models/target.dart';

part 'location_tracking_state.freezed.dart';

/// State for location tracking
@freezed
class LocationTrackingState with _$LocationTrackingState {
  const LocationTrackingState._();

  const factory LocationTrackingState({
    @Default(false) bool isTracking,
    @Default(false) bool isLoading,
    Target? target,
    @Default([]) List<LocationReading> readings,
    int? filterCount,
    String? error,
  }) = _LocationTrackingState;

  /// Returns filtered readings based on filterCount
  List<LocationReading> get filteredReadings {
    if (filterCount == null || filterCount! >= readings.length) {
      return readings;
    }
    // Return the most recent N readings (readings are already in reverse chronological order)
    return readings.sublist(0, filterCount!);
  }
}
