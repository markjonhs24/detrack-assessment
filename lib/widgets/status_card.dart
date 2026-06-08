import 'package:flutter/material.dart';
import '../bloc/location_tracking_state.dart';
import 'widgets.dart';

class StatusCard extends StatelessWidget {
  final LocationTrackingState state;

  const StatusCard({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.09),
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: state.isTracking ? Colors.green : Colors.grey,
                    shape: BoxShape.circle,
                    boxShadow: state.isTracking
                        ? [
                            BoxShadow(
                              color: Colors.green.withValues(alpha: 0.5),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ]
                        : [],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  state.isTracking ? 'Tracking Active' : 'Tracking Stopped',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: state.isTracking
                            ? Colors.green.shade900
                            : Colors.grey.shade700,
                      ),
                ),
              ],
            ),
            if (state.target != null && state.filteredReadings.isNotEmpty) ...[
              const SizedBox(height: 16),
              SizedBox(
                height: 70,
                width: double.infinity,
                child: Stack(
                  children: [
                    Align(
                        alignment: Alignment.topLeft,
                        child: LocationInfoWidget(
                          title: 'Current Location',
                          latitude: state.filteredReadings.first.latitude,
                          longitude: state.filteredReadings.first.longitude,
                          icon: Icons.my_location,
                          iconColor: Colors.blue.shade700,
                          backgroundColor: Colors.blue.shade100,
                        )),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: LocationInfoWidget(
                        title: 'Target Location',
                        latitude: state.target!.targetLat,
                        longitude: state.target!.targetLng,
                        icon: Icons.location_on,
                        iconColor: Colors.red.shade700,
                        backgroundColor: Colors.red.shade100,
                        isReversed: true,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.deepOrange.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.straighten,
                        color: Colors.deepOrange,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Distance',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ' ${state.filteredReadings.first.distance.toStringAsFixed(2)} km',
                            style: TextStyle(
                              color: Colors.deepOrange,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'View on Map',
                        style: TextStyle(
                          color: Colors.deepOrange,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ] else if (state.target != null) ...[
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 16),

              // Target location only (when no readings yet)
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.location_on,
                      color: Colors.red.shade700,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Target Location',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.grey.shade600,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 11,
                                  ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${state.target!.targetLat.toStringAsFixed(6)}, ${state.target!.targetLng.toStringAsFixed(6)}',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
