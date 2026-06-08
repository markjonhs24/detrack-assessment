import 'package:flutter/material.dart';
import '../bloc/location_tracking_state.dart';

/// A modern empty state widget with animated icon
class EmptyReadingsView extends StatelessWidget {
  final LocationTrackingState state;

  const EmptyReadingsView({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(
              state.isLoading ? Icons.hourglass_empty : Icons.location_off,
              size: 64,
              color: Colors.blue.shade300,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            state.isLoading ? 'Initializing...' : 'No location readings yet',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 12),
          if (!state.isTracking && !state.isLoading)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Text(
                'Press the button below to start tracking your location',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade500,
                    ),
              ),
            ),
          if (state.isTracking && !state.isLoading) ...[
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(Colors.blue.shade300),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Waiting for location...',
                    style: TextStyle(
                      color: Colors.blue.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
