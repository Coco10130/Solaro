import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/features/home/domain/entity/daily_guidance_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class DailyGuidanceSection extends StatelessWidget {
  final DailyGuidanceEntity? data;

  const DailyGuidanceSection({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final dailyGuidance = data ?? DailyGuidanceEntity.fallback();

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionTitle(title: "Today's Guidance"),
          const SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: container(
                    Colors.greenAccent,
                    PhosphorIcons.sun(),
                    "Do's",
                    dailyGuidance.dos,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: container(
                    Colors.redAccent,
                    PhosphorIcons.moon(),
                    "Don'ts",
                    dailyGuidance.donts,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
          _header(color, icon, title),
          const SizedBox(height: 16),
          ...items.map((text) => _contents(color, icon, title, text)),
        ],
      ),
    );
  }

  Widget _header(Color color, IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 6),
        Text(
          title,
          style: TextStyle(
            color: color.withValues(alpha: .8),
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _contents(Color color, IconData icon, String title, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            height: 6,
            width: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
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
    );
  }
}
