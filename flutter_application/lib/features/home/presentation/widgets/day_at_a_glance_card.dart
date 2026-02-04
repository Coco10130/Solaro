import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class DayAtAGlanceCard extends StatefulWidget {
  final String category;
  final String heading;
  final String description;

  const DayAtAGlanceCard({
    super.key,
    required this.heading,
    required this.category,
    required this.description,
  });

  @override
  State<DayAtAGlanceCard> createState() => _DayAtAGlanceCardState();
}

class _DayAtAGlanceCardState extends State<DayAtAGlanceCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final color = _getColor(widget.heading);
    final icon = _getIconData(widget.heading);

    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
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
        child: Column(
          children: [
            Row(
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
                AnimatedRotation(
                  turns: _isExpanded ? 0.25 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    PhosphorIcons.caretRight(PhosphorIconsStyle.regular),
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: _isExpanded
                  ? Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: AnimatedOpacity(
                        opacity: _isExpanded ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          widget.description,
                          style: AppTextStyles.bodyRegular.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterData() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.heading.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.captionSemiBold.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          widget.category,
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
