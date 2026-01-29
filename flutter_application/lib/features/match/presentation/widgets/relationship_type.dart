import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/match/domain/entity/relationship_type_entity.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import 'section_title_quick_add.dart';

class RelationshipType extends StatelessWidget {
  const RelationshipType({super.key});

  final List<RelationshipTypeEntity> items = const [
    RelationshipTypeEntity(heading: "Love", subheading: "Romantic Bond"),
    RelationshipTypeEntity(heading: "Business", subheading: "Professional"),
    RelationshipTypeEntity(heading: "Friendship", subheading: "Platonic Vibe"),
    RelationshipTypeEntity(heading: "Family", subheading: "Kinship"),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitleQuickAdd(title: "relationship type"),
        const SizedBox(height: 16),
        _buildRelationshipType(),
      ],
    );
  }

  Widget _buildRelationshipType() {
    return MasonryGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      itemBuilder: (context, index) {
        return _buildRelationshipTypeCard(items[index]);
      },
    );
  }

  Widget _buildRelationshipTypeCard(RelationshipTypeEntity item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 2,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _getIconColor(item.heading).shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(
              _getIconData(item.heading),
              size: 20,
              color: _getIconColor(item.heading),
            ),
          ),
          const SizedBox(height: 12),
          Text(item.heading, style: AppTextStyles.bodySemiBold),
          Text(item.subheading, style: AppTextStyles.captionRegular),
        ],
      ),
    );
  }

  IconData _getIconData(String heading) {
    switch (heading) {
      case "Love":
        return PhosphorIconsRegular.heart;
      case "Business":
        return PhosphorIconsRegular.briefcase;
      case "Friendship":
        return PhosphorIconsRegular.smiley;
      case "Family":
        return PhosphorIconsRegular.users;
      default:
        return PhosphorIconsRegular.info;
    }
  }

  MaterialColor _getIconColor(String heading) {
    switch (heading) {
      case "Love":
        return Colors.red;
      case "Business":
        return Colors.blue;
      case "Friendship":
        return Colors.orange;
      case "Family":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
