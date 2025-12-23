// import 'package:flutter/material.dart';
// import 'package:flutter_application/config/theme/app_colors.dart';
// import 'package:flutter_application/core/ui/custom_border_radius.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// class CosmicTips extends StatelessWidget {
//   const CosmicTips({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return CustomBorderRadius(
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 FaIcon(
//                   FontAwesomeIcons.bullseye,
//                   color: Color(0xFF4EE0B8),
//                   size: 16,
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   'Cosmic Tips for Today',
//                   style: TextStyle(
//                     color: AppColors.textPrimary,
//                     fontWeight: FontWeight.w500,
//                     fontSize: 16,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             cosmicTipsForTodayData(
//               Icons.favorite_border_rounded,
//               AppColors.success,
//               'Love & Relationships',
//               'Venus align favorably. Express your feelings openly to deepen connections.',
//             ),
//             const SizedBox(height: 16),
//             cosmicTipsForTodayData(
//               Icons.home_work_outlined,
//               Colors.blue,
//               'Career & Finance',
//               'Mercury supports communication. Great day for negotiations and presentations.',
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget cosmicTipsForTodayData(
//     IconData icon,
//     Color color,
//     String heading,
//     String description,
//   ) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.start,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: color.withValues(alpha: 0.12),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(icon, color: color),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 heading,
//                 style: TextStyle(
//                   color: AppColors.textPrimary,
//                   // fontWeight: FontWeight.w600,
//                   fontSize: 16,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 description,
//                 style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
