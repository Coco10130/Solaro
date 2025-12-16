import 'package:flutter/material.dart';
import 'package:flutter_application/shared/widget/app_background.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(type: Type.personalization, child: Container()),
    );
  }
}
