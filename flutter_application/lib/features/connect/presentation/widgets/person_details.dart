// import 'package:flutter/material.dart';
// import 'package:flutter_application/config/theme/app_colors.dart';
// import 'package:flutter_application/core/ui/custom_border_radius.dart';

// class PersonDetails extends StatelessWidget {
//   final Color color;
//   final String number;
//   const PersonDetails({super.key, required this.color, required this.number});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Column(
//         children: [
//           Container(
//             height: 120,
//             width: 120,
//             decoration: BoxDecoration(
//               color: color.withValues(alpha: 0.3),
//               gradient: LinearGradient(
//                 colors: [
//                   color.withValues(alpha: 0.4),
//                   color.withValues(alpha: 0.1),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               border: Border.all(color: color.withValues(alpha: 0.2)),
//               shape: BoxShape.circle,
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.camera_alt_outlined,
//                   color: color.withValues(alpha: 0.5),
//                   size: 32,
//                 ),
//                 const SizedBox(height: 4),
//                 Text('Add Photo', style: TextStyle(color: AppColors.textMuted)),
//               ],
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'Person $number',
//             style: TextStyle(
//               color: AppColors.textSecondary,
//               fontWeight: FontWeight.w600,
//               fontSize: 16,
//             ),
//           ),
//           const SizedBox(height: 24),
//           inputField('Name', 'Enter name'),
//           const SizedBox(height: 24),
//           inputField('Birthday', 'mm/dd/yyyy'),
//           const SizedBox(height: 24),
//           inputField('Gender', 'Select'),
//         ],
//       ),
//     );
//   }

//   Widget inputField(String label, String hintText) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: TextStyle(color: AppColors.textSecondary)),
//         const SizedBox(height: 12),
//         CustomBorderRadius(
//           radius: 12,
//           child: TextFormField(
//             style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
//             decoration: InputDecoration(
//               hintText: hintText,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none,
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none,
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
