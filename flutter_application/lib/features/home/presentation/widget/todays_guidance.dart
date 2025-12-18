import 'package:flutter/material.dart';

class TodaysGuidance extends StatelessWidget {
  const TodaysGuidance({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: container(
            Colors.greenAccent,
            Icons.wb_sunny_outlined,
            "Do's",
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: container(
            Colors.redAccent,
            Icons.mode_night_outlined,
            "Don'ts",
          ),
        ),
      ],
    );
  }

  Widget container(Color color, IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  color: color.withValues(alpha: .8),
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                height: 6,
                width: 6,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Text('Example 1', style: TextStyle(color: color)),
            ],
          ),
        ],
      ),
    );
  }
}
