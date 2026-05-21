import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AskTheStars extends StatefulWidget {
  final VoidCallback? onTap;

  const AskTheStars({super.key, required this.onTap});

  @override
  State<AskTheStars> createState() => _AskTheStarsState();
}

class _AskTheStarsState extends State<AskTheStars> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.2),
          ),
          boxShadow:
              Theme.of(context).brightness == Brightness.light && !_isPressed
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            FadeInLeft(
              delay: const Duration(milliseconds: 100),
              child: Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: Assets.images.askTheStarsImage.provider(),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            FadeIn(
              delay: const Duration(milliseconds: 300),
              child: Text(
                'Ask the stars ...',
                style: AppTextStyles.bodyMedium(
                  context,
                ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
              ),
            ),
            const Spacer(),
            const SizedBox(width: 12),
            FadeInRight(
              delay: const Duration(milliseconds: 100),
              child: Icon(
                PhosphorIcons.sparkle(PhosphorIconsStyle.regular),
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
