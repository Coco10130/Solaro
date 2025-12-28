import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';

class CompleteProfilePage extends StatelessWidget {
  const CompleteProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.main,
      child: Container(
        child: Center(child: Text('wala pang data yong auth user')),
      ),
    );
  }
}
