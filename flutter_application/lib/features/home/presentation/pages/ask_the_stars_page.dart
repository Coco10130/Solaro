import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/custom_glow.dart';
import 'package:flutter_application/features/home/presentation/widgets/ask_the_stars.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AskTheStarsPage extends StatelessWidget {
  const AskTheStarsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(top: -150, left: -100, child: CustomGlow(size: 300)),
            _buildBody(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              context.pop();
            },
            child: Icon(PhosphorIcons.arrowLeft(PhosphorIconsStyle.bold)),
          ),
          const SizedBox(height: 24),
          const Spacer(),
          _buildHeading(context),
          const SizedBox(height: 24),
          _buildQuestionsCard(context, "Are you gay?"),
          const SizedBox(height: 16),
          _buildQuestionsCard(context, "You are not gay?"),
          const SizedBox(height: 16),
          _buildQuestionsCard(context, "Are you gay?"),
          const SizedBox(height: 16),
          _buildQuestionsCard(context, "Are you gay?"),
          const SizedBox(height: 24),
          AskTheStars(),
        ],
      ),
    );
  }

  Widget _buildHeading(BuildContext context) {
    return Row(
      children: [
        _buildIconContainer(context),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your Celestial Insight",
                style: AppTextStyles.headingSemiBold(
                  context,
                ).copyWith(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 2),
              Text(
                "Find clarity through cosmic insight",
                style: AppTextStyles.bodyRegular(
                  context,
                ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIconContainer(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            isDark
                ? Colors.deepPurple.shade600
                : Colors.deepPurpleAccent.shade400,
          ],
          stops: const [0.3, 0.7],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
      ),
      child: Icon(
        PhosphorIcons.moonStars(PhosphorIconsStyle.fill),
        size: 28,
        color: isDark ? Colors.amber : Colors.amberAccent,
      ),
    );
  }

  Widget _buildQuestionsCard(BuildContext context, String question) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        question,
        style: AppTextStyles.bodyRegular(
          context,
        ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
      ),
    );
  }
}
