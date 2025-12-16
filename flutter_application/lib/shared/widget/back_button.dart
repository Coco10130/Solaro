import 'package:flutter/material.dart';
import 'package:flutter_application/shared/widget/secondary_button_background.dart';

class BackButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  const BackButtonWidget({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SecondaryButtonBackground(
      leftPad: 11,
      rightPad: 14,
      topPad: 10,
      bottomPad: 12,
      onPressed: onPressed,
      child: Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
    );
  }
}
