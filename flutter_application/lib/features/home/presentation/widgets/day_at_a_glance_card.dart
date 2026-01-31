import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class DayAtAGlanceCard extends StatelessWidget {
  final String category;
  final String description;

  const DayAtAGlanceCard({
    super.key,
    required this.category,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getColor(category);
    final icon = _getIconData(category);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.shade50,
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(child: _buildCenterData()),
          const SizedBox(width: 12),
          IconButton(
            onPressed: () {},
            icon: Icon(
              PhosphorIcons.caretRight(PhosphorIconsStyle.regular),
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterData() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.captionSemiBold.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bodyMedium,
        ),
      ],
    );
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
