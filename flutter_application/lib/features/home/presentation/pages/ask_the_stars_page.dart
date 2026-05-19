import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AskTheStarsPage extends StatelessWidget {
  const AskTheStarsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: Icon(PhosphorIcons.arrowLeft(PhosphorIconsStyle.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
