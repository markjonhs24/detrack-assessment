import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/location_tracking_bloc.dart';
import '../bloc/location_tracking_event.dart';
import '../bloc/location_tracking_state.dart';

/// A modern filter control with reading count display
class FilterControl extends StatelessWidget {
  final LocationTrackingState state;

  const FilterControl({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.filter_list,
                color: Colors.blue.shade700,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'Filter Readings',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${state.filteredReadings.length}/${state.readings.length}',
                  style: TextStyle(
                    color: Colors.blue.shade900,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButton<int?>(
              value: state.filterCount,
              isExpanded: true,
              underline: const SizedBox(),
              icon: Icon(Icons.arrow_drop_down, color: Colors.blue.shade700),
              items: const [
                DropdownMenuItem(
                  value: null,
                  child: Row(
                    children: [
                      Icon(Icons.all_inclusive, size: 20),
                      SizedBox(width: 8),
                      Text('All Readings'),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: 5,
                  child: Row(
                    children: [
                      Icon(Icons.looks_5, size: 20),
                      SizedBox(width: 8),
                      Text('Last 5'),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: 10,
                  child: Row(
                    children: [
                      Icon(Icons.exposure_plus_1, size: 20),
                      SizedBox(width: 8),
                      Text('Last 10'),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: 15,
                  child: Row(
                    children: [
                      Icon(Icons.filter_1, size: 20),
                      SizedBox(width: 8),
                      Text('Last 15'),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: 20,
                  child: Row(
                    children: [
                      Icon(Icons.filter_2, size: 20),
                      SizedBox(width: 8),
                      Text('Last 20'),
                    ],
                  ),
                ),
              ],
              onChanged: (value) {
                context.read<LocationTrackingBloc>().add(
                      LocationTrackingEvent.filterChanged(value),
                    );
              },
            ),
          ),
        ],
      ),
    );
  }
}
