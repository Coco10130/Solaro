import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';
import 'package:flutter_application/features/chat/presentation/widget/user_list_card.dart';

import '../../../../core/ui/custom_search_bar.dart';
import '../../../../core/ui/header.dart';
import '../../../home/presentation/widget/friends_card.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  int _activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Background(
        type: BackgroundType.main,
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 24),
          child: Column(
            children: [
              Header(title: 'Chat', isChat: true),
              const SizedBox(height: 24),
              CustomSearchBar(),
              const SizedBox(height: 24),
              FriendsCard(friendsList: userDataEntitiesList),
              const SizedBox(height: 24),
              tabBar(['Inbox', 'Unread'], _activeIndex, (index) {
                setState(() {
                  _activeIndex = index;
                });
              }),
              const SizedBox(height: 24),
              Expanded(child: _buildTabContent()),
            ],
          ),
        ),
      ),
    );
  }

  Widget inboxChats() {
    return ListView.builder(
      itemCount: userDataEntitiesList.length,
      itemBuilder: (context, index) {
        final user = userDataEntitiesList[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: UserListCard(friendsList: user),
        );
      },
    );
  }

  Widget unreadChats() {
    return ListView.builder(
      itemCount: userDataEntitiesList.length,
      itemBuilder: (context, index) {
        final user = userDataEntitiesList[index];
        return Padding(
          padding: const EdgeInsetsGeometry.only(bottom: 16),
          child: UserListCard(friendsList: user),
        );
      },
    );
  }

  Widget _buildTabContent() {
    switch (_activeIndex) {
      case 0:
        return _inboxTab();
      case 1:
        return _unreadTab();
      default:
        return Container();
    }
  }

  Widget _inboxTab() => inboxChats();

  Widget _unreadTab() => unreadChats();

  Widget tabBar(List<String> tabs, int activeIndex, Function(int) onTabTap) {
    return Row(
      children: List.generate(tabs.length, (index) {
        final isActive = index == activeIndex;

        return GestureDetector(
          onTap: () => onTabTap(index),
          child: Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: isActive ? AppColors.card : null,
              border: Border.all(color: AppColors.card),
            ),
            child: Text(
              tabs[index],
              style: TextStyle(color: AppColors.textPrimary),
            ),
          ),
        );
      }),
    );
  }
}
