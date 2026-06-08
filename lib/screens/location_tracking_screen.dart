import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/location_tracking_bloc.dart';
import '../bloc/location_tracking_event.dart';
import '../bloc/location_tracking_state.dart';
import '../widgets/widgets.dart';

class LocationTrackingScreen extends StatelessWidget {
  const LocationTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: BlocConsumer<LocationTrackingBloc, LocationTrackingState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.white),
                    const SizedBox(width: 12),
                    Expanded(child: Text(state.error!)),
                  ],
                ),
                backgroundColor: Colors.red.shade600,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                duration: const Duration(seconds: 4),
              ),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              CustomAppBar(state: state),
              StatusCard(state: state),
              Expanded(
                child: state.filteredReadings.isEmpty
                    ? EmptyReadingsView(state: state)
                    : ListView.builder(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          top: 8,
                          bottom: 100,
                        ),
                        itemCount: state.filteredReadings.length,
                        itemBuilder: (context, index) {
                          final reading = state.filteredReadings[index];
                          final readingNumber = state.readings.length - index;
                          return LocationReadingItem(
                            reading: reading,
                            index: readingNumber,
                            isLatest: index == 0,
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton:
          BlocBuilder<LocationTrackingBloc, LocationTrackingState>(
        builder: (context, state) {
          return FloatingActionButton.extended(
            onPressed: state.isLoading
                ? null
                : () {
                    if (state.isTracking) {
                      context.read<LocationTrackingBloc>().add(
                            const LocationTrackingEvent.stopTracking(),
                          );
                    } else {
                      context.read<LocationTrackingBloc>().add(
                            const LocationTrackingEvent.startTracking(),
                          );
                    }
                  },
            icon: Icon(
              state.isTracking ? Icons.stop_circle : Icons.play_circle,
              size: 28,
              color: Colors.white,
            ),
            label: Text(
              state.isTracking ? 'Stop' : 'Start Tracking',
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white),
            ),
            backgroundColor:
                state.isTracking ? Colors.deepOrange : Colors.green.shade600,
            elevation: 6,
          );
        },
      ),
    );
  }
}
