import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/transit_entity.dart';

// class TransitBannerCard extends StatelessWidget {
//   final TransitEntity? transit;
//   final bool isWidthFull;

//   const TransitBannerCard({
//     super.key,
//     required this.transit,
//     this.isWidthFull = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final astrology = transit?.astrologyDetails;

//     return Container(
//       width: isWidthFull
//           ? double.infinity
//           : MediaQuery.of(context).size.width * 0.8,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Theme.of(context).cardColor,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildTopRow(context),
//           const SizedBox(height: 16),
//           Text(
//             '${astrology?.transitPlanet ?? ""} ${astrology?.aspect ?? ""} ${astrology?.natalPlanet ?? ""}',
//             style: AppTextStyles.bodySemiBold(context),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             transit?.theme ?? "",
//             style: AppTextStyles.captionRegular(
//               context,
//             ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
//           ),
//           const SizedBox(height: 12),
//           _buildMeaning(context),
//           const SizedBox(height: 12),
//           Divider(height: 1, color: Theme.of(context).dividerColor),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(3),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(
//                     color: Theme.of(context).colorScheme.onSecondary,
//                   ),
//                 ),
//                 child: Container(
//                   height: 3,
//                   width: 3,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Theme.of(context).colorScheme.onSecondary,
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               Text(
//                 transit?.intensity.level ?? "",
//                 style: AppTextStyles.captionRegular(context).copyWith(
//                   fontSize: 12,
//                   color: Theme.of(context).colorScheme.onTertiary,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTopRow(BuildContext context) {
//     final color = StringColorUtil.getCategoryColor(transit?.category ?? "");

//     return Row(
//       children: [
//         // Category badge
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//           decoration: BoxDecoration(
//             color: color.withValues(alpha: 0.12),
//             borderRadius: BorderRadius.circular(99),
//           ),
//           child: Text(
//             transit?.category.capitalize() ?? "",
//             style: AppTextStyles.captionBold(
//               context,
//             ).copyWith(color: color, fontSize: 11),
//           ),
//         ),
//         const SizedBox(width: 6),

//         // Timing badge
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//           decoration: BoxDecoration(
//             color: Theme.of(context).colorScheme.surface,
//             borderRadius: BorderRadius.circular(99),
//           ),
//           child: Text(
//             transit?.timing.label ?? "",
//             style: AppTextStyles.captionRegular(context).copyWith(
//               fontSize: 11,
//               color: Theme.of(context).colorScheme.onSecondary,
//             ),
//           ),
//         ),
//         const Spacer(),

//         // Orb
//         Text(
//           transit?.intensity.orbDisplay ?? "",
//           style: AppTextStyles.captionRegular(context).copyWith(
//             fontSize: 11,
//             color: Theme.of(context).colorScheme.onTertiary,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildMeaning(BuildContext context) {
//     return Text(
//       transit?.meaning ?? "",
//       maxLines: 2,
//       overflow: TextOverflow.ellipsis,
//       style: AppTextStyles.captionRegular(
//         context,
//       ).copyWith(color: Theme.of(context).colorScheme.onSecondary, height: 1.5),
//     );
//   }
// }

class TransitBannerCard extends StatelessWidget {
  final TransitEntity? transit;
  final bool isWidthFull;

  const TransitBannerCard({super.key, this.transit, this.isWidthFull = false});

  @override
  Widget build(BuildContext context) {
    final astrology = transit?.astrologyDetails;
    return Container(
      width: isWidthFull
          ? double.infinity
          : MediaQuery.of(context).size.width * 0.8,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.1),
            ),
            child: Icon(
              PhosphorIconsBold.planet,
              color: Theme.of(context).colorScheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${astrology?.transitPlanet ?? ""} ${astrology?.aspect ?? ""} ${astrology?.natalPlanet ?? ""}',
                  style: AppTextStyles.bodySemiBold(context),
                ),
                const SizedBox(height: 4),
                Text(
                  transit?.theme ?? "",
                  style: AppTextStyles.captionRegular(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              transit?.timing.label ?? "",
              style: AppTextStyles.captionRegular(context).copyWith(
                fontSize: 11,
                color: Theme.of(context).colorScheme.onSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
