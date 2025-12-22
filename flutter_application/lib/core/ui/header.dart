import 'package:flutter/material.dart';
import 'package:flutter_application/core/ui/back_button.dart';
import 'package:go_router/go_router.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        BackButtonWidget(
          onTap: () {
            context.pop();
          },
        ),
        Container(),
        Container(),
      ],
    );
  }
}
