import 'package:flutter/material.dart';
import 'package:flutter_application/features/ask_the_stars/presentation/pages/ask_the_stars_page.dart';

import 'bubble.dart';
import 'dot.dart';

class ChatList extends StatelessWidget {
  final ScrollController scrollController;
  final List<ChatMessage> messages;
  final bool isLoading;

  const ChatList({
    super.key,
    required this.scrollController,
    required this.messages,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: ListView.separated(
        controller: scrollController,
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          top: 12,
          bottom: 144,
        ),
        itemCount: messages.length + (isLoading ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          if (index == messages.length) {
            return Align(
              alignment: Alignment.centerLeft,
              child: _buildTypingBubble(context),
            );
          }
          final msg = messages[index];
          return Align(
            alignment: msg.isUser
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: Bubble(msg: msg),
          );
        },
      ),
    );
  }

  Widget _buildTypingBubble(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (i) => Dot(delay: i * 200)),
      ),
    );
  }
}
