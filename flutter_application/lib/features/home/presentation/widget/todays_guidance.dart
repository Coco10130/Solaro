import 'package:flutter/material.dart';
import 'package:flutter_application/features/home/domain/entities/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodaysGuidance extends StatelessWidget {
  const TodaysGuidance({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (prev, curr) =>
          prev.dailyGuidance != curr.dailyGuidance ||
          prev.dailyGuidanceStatus != curr.dailyGuidanceStatus,
      builder: (context, state) {
        final dailyGuidance =
            state.dailyGuidance ?? DailyGuidanceEntity.fallback();

        return Row(
          children: [
            Expanded(
              child: container(
                Colors.greenAccent,
                Icons.wb_sunny_outlined,
                "Do's",
                dailyGuidance.dos,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: container(
                Colors.redAccent,
                Icons.mode_night_outlined,
                "Don'ts",
                dailyGuidance.donts,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget container(
    Color color,
    IconData icon,
    String title,
    List<String> items,
  ) {
    return Container(
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 4),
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

          ...items.map(
            (text) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    height: 6,
                    width: 6,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      text,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: color, fontSize: 12),
                      softWrap: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
