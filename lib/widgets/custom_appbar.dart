import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/location_tracking_bloc.dart';
import '../bloc/location_tracking_event.dart';
import '../bloc/location_tracking_state.dart';

class CustomAppBar extends StatelessWidget {
  final LocationTrackingState state;

  const CustomAppBar({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: 70,
        left: 24,
        right: 24,
        bottom: 30,
      ),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.deepOrange.shade300, Colors.deepOrange.shade500],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.menu_rounded,
              color: Colors.white,
            ),
          ),
          Column(
            children: [
              const Text(
                "Location Tracker",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Real-time location monitoring",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          _buildFilterButton(context),
        ],
      ),
    );
  }

  Widget _buildFilterButton(BuildContext context) {
    if (state.readings.isEmpty) {
      return IconButton(
        onPressed: () {},
        icon: const Icon(
          Icons.filter_list_outlined,
          color: Colors.white,
        ),
      );
    }

    return PopupMenuButton<int?>(
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(
            Icons.filter_list,
            color: Colors.white,
          ),
          if (state.filterCount != null)
            Positioned(
              right: -4,
              top: -4,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(
                  minWidth: 16,
                  minHeight: 16,
                ),
                child: Center(
                  child: Text(
                    '${state.filterCount}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      tooltip: 'Filter Readings',
      offset: const Offset(0, 50),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      itemBuilder: (context) => [
        PopupMenuItem<int?>(
          value: null,
          child: _buildFilterOption(
            context,
            'All Readings',
            state.readings.length,
            state.filterCount == null,
          ),
        ),
        PopupMenuItem<int?>(
          value: 5,
          child: _buildFilterOption(
            context,
            'Last 5',
            state.readings.length >= 5 ? 5 : state.readings.length,
            state.filterCount == 5,
          ),
        ),
        PopupMenuItem<int?>(
          value: 10,
          child: _buildFilterOption(
            context,
            'Last 10',
            state.readings.length >= 10 ? 10 : state.readings.length,
            state.filterCount == 10,
          ),
        ),
        PopupMenuItem<int?>(
          value: 1,
          child: _buildFilterOption(
            context,
            'Latest Only',
            1,
            state.filterCount == 1,
          ),
        ),
        PopupMenuItem<int?>(
          value: 2,
          child: _buildFilterOption(
            context,
            'Last 2',
            state.readings.length >= 2 ? 2 : state.readings.length,
            state.filterCount == 2,
          ),
        ),
      ],
      onSelected: (filterCount) {
        context.read<LocationTrackingBloc>().add(
              LocationTrackingEvent.filterChanged(filterCount),
            );
      },
    );
  }

  Widget _buildFilterOption(
    BuildContext context,
    String label,
    int count,
    bool isSelected,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.deepOrange : null,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color:
                isSelected ? Colors.deepOrange.shade50 : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSelected
                  ? Colors.deepOrange.shade900
                  : Colors.grey.shade700,
            ),
          ),
        ),
      ],
    );
  }
}
