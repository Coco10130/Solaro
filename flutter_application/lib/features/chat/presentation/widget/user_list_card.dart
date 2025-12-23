// import 'package:flutter/material.dart';
// import 'package:flutter_application/config/theme/app_colors.dart';
// import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';
// import 'package:flutter_application/core/ui/custom_border_radius.dart';
// import 'package:getwidget/getwidget.dart';

// class UserListCard extends StatelessWidget {
//   final UserEntities friendsList;
//   const UserListCard({super.key, required this.friendsList});

//   @override
//   Widget build(BuildContext context) {
//     return CustomBorderRadius(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           mainAxisSize: MainAxisSize.max,
//           children: [
//             Stack(
//               children: [
//                 Container(
//                   height: 50,
//                   width: 50,
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade900,
//                     shape: BoxShape.circle,
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadiusGeometry.circular(500),
//                     child: friendsList.image != null
//                         ? Image.network(friendsList.image!)
//                         : Icon(
//                             Icons.person,
//                             color: Colors.grey.shade700,
//                             size: 16,
//                           ),
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 2,
//                   right: 2,
//                   child: Container(
//                     height: 10,
//                     width: 10,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: friendsList.status == true
//                           ? AppColors.success
//                           : null,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Text(
//                         friendsList.name,
//                         style: TextStyle(
//                           color: AppColors.textPrimary,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const Spacer(),
//                       Text(
//                         '11:45 PM',
//                         style: TextStyle(color: AppColors.textMuted),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   Row(
//                     children: [
//                       Text(
//                         'You: What???',
//                         style: TextStyle(color: AppColors.textMuted),
//                       ),
//                       const Spacer(),
//                       GFBadge(
//                         size: 24,
//                         color: AppColors.primary,
//                         shape: GFBadgeShape.circle,
//                         child: Center(child: Text('1')),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
