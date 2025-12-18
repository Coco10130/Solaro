import 'package:flutter/material.dart';
import 'package:flutter_application/core/widget/app_background.dart';

class VoidPage extends StatelessWidget {
  const VoidPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: AppBackground(
      type: AppBackgroundType.personalization,
      child: Container()));
  }
}
