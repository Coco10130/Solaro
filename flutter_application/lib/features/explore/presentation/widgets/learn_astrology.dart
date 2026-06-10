import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class LearnAstrology extends StatelessWidget {
  const LearnAstrology({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xFF200E35),
        borderRadius: BorderRadius.circular(24),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(children: [_buildLightRadius(), _buildContents(context)]),
      ),
    );
  }

  Widget _buildLightRadius() {
    return Positioned(
      top: 0,
      right: -20,
      bottom: 0,
      child: Center(
        child: Container(
          height: 80,
          width: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.transparent,
            boxShadow: [
              BoxShadow(
                color: Color(0xFF5E53AC),
                blurRadius: 120,
                spreadRadius: 70,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContents(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Learn Astrology",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.headingMedium(context).copyWith(
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                    height: 0.9,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Master the basics of charts.",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.captionRegular(
                    context,
                  ).copyWith(color: Colors.white70, height: 0.9),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white12,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(PhosphorIconsRegular.play, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
