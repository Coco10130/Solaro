import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/core/utils/color_util.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/match/domain/entity/relationship_type_entity.dart';
import 'package:flutter_application/features/match/presentation/bloc/match_details/match_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/icon_utils.dart';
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
        return FadeInUp(
          delay: Duration(milliseconds: 200 + 100 * index),
          child: _buildRelationshipTypeCard(context, items[index]),
        );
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
          SelectRelationshipTypeEvent(relationshipType: item.heading),
        );
      },
      child: _buildCardContainer(
        context,
        isSelected,
        item.heading,
        item.subheading,
      ),
    );
  }

  Widget _buildCardContainer(
    BuildContext context,
    bool isSelected,
    String heading,
    String subheading,
  ) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).dividerColor.withValues(alpha: 0.1),
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.2),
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
      child: _buildCardContents(context, heading, subheading),
    );
  }

  Widget _buildCardContents(
    BuildContext context,
    String heading,
    String subheading,
  ) {
    final color = StringColorUtil.getRelationshipTypeColor(heading);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark ? color.withValues(alpha: 0.2) : color.shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(
            IconUtils.getRelationshipTypeIcon(heading),
            size: 20,
            color: color,
          ),
        ),
        const SizedBox(height: 12),
        Text(heading.capitalize(), style: AppTextStyles.bodySemiBold(context)),
        Text(subheading, style: AppTextStyles.captionRegular(context)),
      ],
    );
  }
}
