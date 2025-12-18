import 'package:flutter/material.dart';
import 'package:flutter_application/core/widget/app_background.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: AppBackground(
      type: AppBackgroundType.personalization,child: Container()));
  }
}
