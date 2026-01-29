import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:go_router/go_router.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            children: [
              const Spacer(),
              PrimaryButton(
                label: "Get Started",
                onTap: () {
                  context.push('/auth-layout');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
