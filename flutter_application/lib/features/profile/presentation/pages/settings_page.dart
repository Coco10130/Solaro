import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(type: BackgroundType.main, child: CustomScrollView());
  }
}
