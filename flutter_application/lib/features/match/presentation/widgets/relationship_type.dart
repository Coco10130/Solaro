import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/match/domain/entity/relationship_type_entity.dart';
import 'package:flutter_application/features/match/presentation/bloc/match_details/match_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../bloc/match_details/match_details_bloc.dart';
import '../bloc/match_details/match_details_event.dart';
import 'section_title_quick_add.dart';

class RelationshipType extends StatelessWidget {
  final MatchDetailsState matchDetailsState;

  const RelationshipType({super.key, required this.matchDetailsState});

  final List<RelationshipTypeEntity> items = const [
    RelationshipTypeEntity(heading: "love", subheading: "Romantic Bond"),
    RelationshipTypeEntity(heading: "business", subheading: "Professional"),
    RelationshipTypeEntity(heading: "friendship", subheading: "Platonic Vibe"),
    RelationshipTypeEntity(heading: "family", subheading: "Kinship"),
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
        return _buildRelationshipTypeCard(context, items[index]);
      },
    );
  }

  Widget _buildRelationshipTypeCard(
    BuildContext context,
    RelationshipTypeEntity item,
  ) {
    final isSelected =
        matchDetailsState.matchEntity?.relationshipType == item.heading;

    return GestureDetector(
      onTap: () {
        context.read<MatchDetailsBloc>().add(
          SelectRelationshipTypeEvent(
            relationshipType: item.heading,
          ),
        );
      },
      child: _buildCardContainer(isSelected, item.heading, item.subheading),
    );
  }

  Widget _buildCardContainer(
    bool isSelected,
    String heading,
    String subheading,
  ) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? AppColors.primary
              : AppColors.borderLight.withValues(alpha: 0.1),
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 2,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: _buildCardContents(heading, subheading),
    );
  }

  Widget _buildCardContents(String heading, String subheading) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _getIconColor(heading).shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(
            _getIconData(heading),
            size: 20,
            color: _getIconColor(heading),
          ),
        ),
        const SizedBox(height: 12),
        Text(heading.capitalize(), style: AppTextStyles.bodySemiBold),
        Text(subheading, style: AppTextStyles.captionRegular),
      ],
    );
  }

  IconData _getIconData(String heading) {
    switch (heading) {
      case "love":
        return PhosphorIconsRegular.heart;
      case "business":
        return PhosphorIconsRegular.briefcase;
      case "friendship":
        return PhosphorIconsRegular.smiley;
      case "family":
        return PhosphorIconsRegular.users;
      default:
        return PhosphorIconsRegular.info;
    }
  }

  MaterialColor _getIconColor(String heading) {
    switch (heading) {
      case "love":
        return Colors.red;
      case "business":
        return Colors.blue;
      case "friendship":
        return Colors.orange;
      case "family":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
