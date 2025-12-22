// import 'package:flutter/material.dart';
// import 'package:flutter_application/core/storage/secure_storage.dart';
// import 'package:flutter_application/core/ui/app_background.dart';

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final SecureStorage storage = SecureStorage();
//     return Scaffold(
//       body: AppBackground(
//         type: AppBackgroundType.chat,
//         child: FutureBuilder<Map<String, String?>>(
//           future: storage.getData(),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (snapshot.hasError) {
//               return Center(child: Text('Error: ${snapshot.error}'));
//             } else if (!snapshot.hasData || snapshot.data!['token'] == null) {
//               return const Center(child: Text('No data found'));
//             } else {
//               final token = snapshot.data!['token'];
//               return Center(child: Text('Token: $token'));
//             }
//           },
//         ),
//       ),
//     );
//   }
// }
