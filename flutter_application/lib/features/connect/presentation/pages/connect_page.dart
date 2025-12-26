import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/core/ui/card_background.dart';
import 'package:flutter_application/core/ui/primary_button.dart';

import '../../../../core/ui/header.dart';

class ConnectPage extends StatelessWidget {
  const ConnectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.secondary,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 18),
        child: _body(),
      ),
    );
  }

  Widget _body() {
    return Column(
      children: [
        Header(title: 'Link', isNotification: true),
        const SizedBox(height: 24),
        Expanded(child: Center(child: _heartIcon())),
        const SizedBox(height: 24),
        Text(
          'Check your love compatibility',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Add the person's details to see the result",
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        Expanded(child: _person()),
        const SizedBox(height: 24),
        const Spacer(),
        PrimaryButton(text: 'Check Compatibility'),
      ],
    );
  }

  Widget _heartIcon() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFDB2777)),
        shape: BoxShape.circle,
        color: Color(0xFFDB2777).withValues(alpha: 0.24),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFDB2777).withValues(alpha: 0.24),
            blurRadius: 48,
            spreadRadius: 32,
          ),
        ],
      ),
      child: Icon(Icons.favorite_rounded, color: AppColors.textPrimary),
    );
  }

  Widget _person() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _personAddDetails('Person 1'),
        const SizedBox(width: 24),
        Icon(Icons.add_rounded, color: AppColors.textSecondary),
        const SizedBox(width: 24),
        _personAddDetails('Person 2'),
      ],
    );
  }

  Widget _personAddDetails(String person) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CardBackground(
          stroke: false,
          radius: 500,
          child: SizedBox(
            height: 120,
            width: 120,
            child: Center(
              child: Icon(Icons.person_add, color: AppColors.textSecondary),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(person, style: TextStyle(color: AppColors.textPrimary)),
      ],
    );
  }
}
