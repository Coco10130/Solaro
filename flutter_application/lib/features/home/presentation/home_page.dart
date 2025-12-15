import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/shared/widget/app_background.dart';
import 'package:flutter_application/shared/widget/secondary_button_background.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF000000), Color(0x00000000)],
                    stops: [0.50, 1],
                  ),
                ),
              ),
            ),
            Column(
              children: [
                header(),
                const SizedBox(height: 24),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      7,
                      (index) => Container(
                        height: 50,
                        width: 50,
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade900,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget header() {
    return Row(
      children: [
        Expanded(
          // child: Text(
          //   'Hi, John Doe! 👋',
          //   style: TextStyle(
          //     color: AppColors.textPrimary,
          //     fontSize: 24,
          //     fontWeight: FontWeight.w500,
          //   ),
          // ),
          child: Container(),
        ),
        SecondaryButtonBackground(
          leftPad: 12,
          rightPad: 12,
          topPad: 12,
          bottomPad: 12,
          child: Icon(
            Icons.notifications_outlined,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
