// import 'package:flutter/material.dart';
// import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';
// import 'package:flutter_application/core/ui/app_background.dart';
// import 'package:flutter_application/core/ui/custom_search_bar.dart';
// import 'package:flutter_application/features/chat/presentation/widget/user_list_card.dart';

// class ChatPage extends StatefulWidget {
//   const ChatPage({super.key});

//   @override
//   State<ChatPage> createState() => _ChatPageState();
// }

// class _ChatPageState extends State<ChatPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: AppBackground(
//         topPad: 0,
//         botPad: 0,
//         type: AppBackgroundType.chat,
//         child: CustomScrollView(
//           slivers: [
//             SliverToBoxAdapter(child: CustomSearchBar()),
//             SliverToBoxAdapter(child: const SizedBox(height: 24)),
//             sliverList(context),
//             SliverToBoxAdapter(child: const SizedBox(height: 112)),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget sliverList(BuildContext context) {
//     return SliverList(
//       delegate: SliverChildBuilderDelegate((context, index) {
//         final user = userDataEntitiesList[index];
//         return Padding(
//           padding: const EdgeInsetsGeometry.only(bottom: 16),
//           child: UserListCard(friendsList: user),
//         );
//       }, childCount: userDataEntitiesList.length),
//     );
//   }
// }
