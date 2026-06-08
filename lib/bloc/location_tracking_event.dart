import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart';

part 'location_tracking_event.freezed.dart';

/// Events for location tracking
@freezed
class LocationTrackingEvent with _$LocationTrackingEvent {
  /// Event to start location tracking
  const factory LocationTrackingEvent.startTracking() = StartTracking;

  /// Event to stop location tracking
  const factory LocationTrackingEvent.stopTracking() = StopTracking;

  /// Event when location is updated
  const factory LocationTrackingEvent.locationUpdated({
    required Position position,
    required double distance,
  }) = LocationUpdated;

  /// Event when filter is changed
  const factory LocationTrackingEvent.filterChanged(int? filterCount) =
      FilterChanged;
}
