import 'package:flutter/material.dart';
import 'package:flutter_application/core/ui/background.dart';

class VoidPage extends StatelessWidget {
  const VoidPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(type: BackgroundType.secondary, child: Container());
  }
}
