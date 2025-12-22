// import 'package:flutter/material.dart';
// import 'package:flutter_application/config/theme/app_colors.dart';
// import 'package:flutter_application/config/theme/app_gradients.dart';
// import 'package:flutter_application/core/ui/app_background.dart';
// import 'package:flutter_application/core/ui/primary_button.dart';
// import 'package:flutter_application/features/connect/presentation/widgets/percentage_filter.dart';
// import 'package:flutter_application/features/connect/presentation/widgets/person_details.dart';

// class ConnectPage extends StatelessWidget {
//   const ConnectPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: AppBackground(
//         topPad: 0,
//         botPad: 0,
//         type: AppBackgroundType.connection,
//         child: CustomScrollView(slivers: [body()]),
//       ),
//     );
//   }

//   Widget body() {
//     return SliverFillRemaining(
//       hasScrollBody: false,
//       child: Column(
//         children: [
//           const SizedBox(height: 24),
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: AppGradients.secondary.withOpacity(0.2),
//               border: Border.all(color: Colors.red.shade300, width: 0.1),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.red.shade300.withValues(alpha: 0.4),
//                   blurRadius: 32,
//                   spreadRadius: 6,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Center(
//               child: Icon(Icons.favorite_rounded, color: Colors.red.shade300),
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'Compatibility Test',
//             style: TextStyle(
//               color: AppColors.textPrimary,
//               fontSize: 24,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             'Discover your cosmic connection ✨',
//             style: TextStyle(
//               color: AppColors.textSecondary,
//               fontWeight: FontWeight.w300,
//             ),
//           ),
//           const SizedBox(height: 32),
//           Row(
//             children: [
//               PersonDetails(color: Colors.red.shade300, number: '1'),
//               const SizedBox(width: 32),
//               PersonDetails(color: Colors.blue.shade300, number: '2'),
//             ],
//           ),
//           const SizedBox(height: 24),
//           // Container(
//           //   width: double.infinity,
//           //   height: 0.5,
//           //   decoration: BoxDecoration(
//           //     color: AppColors.textMuted.withValues(alpha: .3),
//           //   ),
//           // ),
//           // const SizedBox(height: 24),
//           // PercentageFilter(),
//           // const SizedBox(height: 24),
//           PrimaryButton(text: 'Check Compatibility'),
//           const SizedBox(height: 120),
//         ],
//       ),
//     );
//   }
// }
