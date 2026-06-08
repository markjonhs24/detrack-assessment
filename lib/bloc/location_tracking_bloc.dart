import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/location_reading.dart';
import '../services/location_service.dart';
import '../repositories/target_repository.dart';
import '../repositories/readings_repository.dart';
import '../utils/distance_calculator.dart';
import 'location_tracking_event.dart';
import 'location_tracking_state.dart';

/// BLoC for managing location tracking
class LocationTrackingBloc
    extends Bloc<LocationTrackingEvent, LocationTrackingState> {
  final LocationService _locationService;
  final TargetRepository _targetRepository;
  final ReadingsRepository _readingsRepository;

  Timer? _locationTimer;

  LocationTrackingBloc({
    required LocationService locationService,
    required TargetRepository targetRepository,
    required ReadingsRepository readingsRepository,
  })  : _locationService = locationService,
        _targetRepository = targetRepository,
        _readingsRepository = readingsRepository,
        super(const LocationTrackingState()) {
    on<StartTracking>(_onStartTracking);
    on<StopTracking>(_onStopTracking);
    on<LocationUpdated>(_onLocationUpdated);
    on<FilterChanged>(_onFilterChanged);
  }

  /// Handles start tracking event
  Future<void> _onStartTracking(
    StartTracking event,
    Emitter<LocationTrackingState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true, error: null));

      // Load target coordinates
      final target = await _targetRepository.loadTarget();

      emit(state.copyWith(
        target: target,
        isTracking: true,
        isLoading: false,
      ));

      // Start periodic location updates (every 5 seconds)
      _locationTimer = Timer.periodic(
        const Duration(seconds: 5),
        (_) async {
          try {
            final position = await _locationService.getCurrentPosition();

            // Calculate distance using Haversine formula
            final distance = DistanceCalculator.calculateDistance(
              lat1: position.latitude,
              lon1: position.longitude,
              lat2: target.targetLat,
              lon2: target.targetLng,
            );

            // Add location updated event
            add(LocationTrackingEvent.locationUpdated(
              position: position,
              distance: distance,
            ));
          } catch (e) {
            emit(state.copyWith(
              error: e.toString(),
              isTracking: false,
            ));
            _locationTimer?.cancel();
          }
        },
      );

      // Get initial location immediately
      try {
        final position = await _locationService.getCurrentPosition();
        final distance = DistanceCalculator.calculateDistance(
          lat1: position.latitude,
          lon1: position.longitude,
          lat2: target.targetLat,
          lon2: target.targetLng,
        );
        add(LocationTrackingEvent.locationUpdated(
          position: position,
          distance: distance,
        ));
      } catch (e) {
        emit(state.copyWith(error: e.toString()));
      }
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isTracking: false,
        error: 'Failed to start tracking: ${e.toString()}',
      ));
    }
  }

  /// Handles stop tracking event
  void _onStopTracking(
    StopTracking event,
    Emitter<LocationTrackingState> emit,
  ) {
    _locationTimer?.cancel();
    _locationTimer = null;

    emit(state.copyWith(
      isTracking: false,
      error: null,
    ));
  }

  /// Handles location updated event
  void _onLocationUpdated(
    LocationUpdated event,
    Emitter<LocationTrackingState> emit,
  ) {
    final reading = LocationReading(
      timestamp: DateTime.now(),
      latitude: event.position.latitude,
      longitude: event.position.longitude,
      distance: event.distance,
    );

    _readingsRepository.addReading(reading);

    emit(state.copyWith(
      readings: _readingsRepository.getAllReadings(),
    ));
  }

  /// Handles filter changed event
  void _onFilterChanged(
    FilterChanged event,
    Emitter<LocationTrackingState> emit,
  ) {
    emit(state.copyWith(filterCount: event.filterCount));
  }

  @override
  Future<void> close() {
    _locationTimer?.cancel();
    return super.close();
  }
}
