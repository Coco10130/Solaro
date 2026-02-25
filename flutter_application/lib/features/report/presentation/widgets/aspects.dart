import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/color_util.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/report/domain/entity/aspects_points_response_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/report_section_title.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../core/utils/icon_utils.dart';

class Aspects extends StatelessWidget {
  final AspectsPointsResponseEntity? aspects;

  const Aspects({super.key, required this.aspects});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        _buildAspectsList(),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          ReportSectionTitle(title: 'Aspects'),
          const Spacer(),
          Icon(
            PhosphorIcons.funnel(PhosphorIconsStyle.regular),
            color: Theme.of(context).colorScheme.onSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildAspectsList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: aspects?.aspects.length ?? 0,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final aspect = aspects!.aspects[index];
        return FadeInLeft(
          delay: Duration(milliseconds: 100 + 100 * index),
          child: _buildAspectCard(context, aspect),
        );
      },
    );
  }

  Widget _buildAspectCard(BuildContext context, AspectsEntity aspect) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Stack(
              children: [
                Positioned(
                  left: 30,
                  child: _buildPlanetContainer(
                    isDark,
                    context,
                    aspect.between[1],
                  ), // Second planet
                ),
                _buildPlanetContainer(isDark, context, aspect.between[0]),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  aspect.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyBold(context),
                ),
                Text(
                  "${aspect.type.capitalize()} • ${aspect.orbDisplay}",
                  style: AppTextStyles.captionRegular(context),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.green.withValues(alpha: 0.2)
                  : Colors.green.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text(
                aspect.aspect.toUpperCase(),
                style: AppTextStyles.captionBold(
                  context,
                ).copyWith(color: Colors.green, fontSize: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanetContainer(
    bool isDark,
    BuildContext context,
    String planet,
  ) {
    final planetColor = StringColorUtil.planetColor(planet);

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isDark
            ? Color.alphaBlend(
                planetColor.withValues(alpha: 0.15),
                Theme.of(context).scaffoldBackgroundColor,
              )
            : planetColor.shade50,
        shape: BoxShape.circle,
        border: Border.all(
          color: Theme.of(context).scaffoldBackgroundColor,
          width: 2,
        ),
      ),
      child: Center(
        child: Icon(
          IconUtils.getPlanetIcon(planet),
          color: planetColor,
          size: 20,
        ),
      ),
    );
  }
}
