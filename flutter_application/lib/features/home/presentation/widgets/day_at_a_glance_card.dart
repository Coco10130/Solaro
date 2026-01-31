import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/home/domain/entity/day_at_a_glance_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class DayAtAGlanceCard extends StatelessWidget {
  final DayAtAGlanceEntity item;

  const DayAtAGlanceCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  IconData _getIconData(String status) {
    switch (status) {
      case 'Love':
        return PhosphorIcons.heart(PhosphorIconsStyle.light);
      case 'Work':
        return PhosphorIcons.briefcase(PhosphorIconsStyle.light);
      case 'Self':
        return PhosphorIcons.person(PhosphorIconsStyle.light);
      default:
        return PhosphorIcons.question(PhosphorIconsStyle.light);
    }
  }

  MaterialColor _getColor(String status) {
    switch (status) {
      case "Love":
        return Colors.pink;
      case "Work":
        return Colors.blue;
      case "Self":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
