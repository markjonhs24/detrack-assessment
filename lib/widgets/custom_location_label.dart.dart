import 'package:flutter/material.dart';

class LocationInfoWidget extends StatelessWidget {
  const LocationInfoWidget({
    super.key,
    required this.title,
    required this.latitude,
    required this.longitude,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    this.isReversed = false,
  });

  final String title;
  final double latitude;
  final double longitude;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final bool isReversed;

  @override
  Widget build(BuildContext context) {
    final iconWidget = Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: 16,
      ),
    );

    final textWidget = Column(
      crossAxisAlignment:
          isReversed ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w600,
                fontSize: 11,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          '${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)}',
          textAlign: isReversed ? TextAlign.end : TextAlign.start,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 10,
              ),
        ),
      ],
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: isReversed
          ? [
              textWidget,
              const SizedBox(width: 8),
              iconWidget,
            ]
          : [
              iconWidget,
              const SizedBox(width: 8),
              textWidget,
            ],
    );
  }
}
