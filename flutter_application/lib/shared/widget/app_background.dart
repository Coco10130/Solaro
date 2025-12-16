import 'package:flutter/material.dart';

enum Type { personalization, home }

class AppBackground extends StatelessWidget {
  final Widget child;
  final Type type;
  final double? botPad;
  const AppBackground({
    super.key,
    required this.child,
    required this.type,
    this.botPad,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.fromLTRB(24, 32, 24, botPad ?? 32),
      decoration: BoxDecoration(
        color: Colors.black,
        image: type == Type.personalization
            ? const DecorationImage(
                image: AssetImage('assets/images/background.png'),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: SafeArea(child: child),
    );
  }
}
