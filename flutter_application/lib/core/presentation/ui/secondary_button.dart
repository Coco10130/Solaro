import 'package:flutter/material.dart';

import '../../../config/theme/app_text_styles.dart';

class SecondaryButton extends StatefulWidget {
  final VoidCallback? onTap;
  final bool isDisabled;
  final double radius;

  const SecondaryButton({
    super.key,
    required this.onTap,
    this.isDisabled = false,
    this.radius = 500,
  });

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final disabled = widget.isDisabled;

    return GestureDetector(
      onTapDown: disabled ? null : (_) => setState(() => _isPressed = true),
      onTapUp: disabled ? null : (_) => setState(() => _isPressed = false),
      onTapCancel: disabled ? null : () => setState(() => _isPressed = false),
      onTap: disabled ? null : widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            border: Border.all(color: Theme.of(context).dividerColor),
            color: _isPressed
                ? Theme.of(context).colorScheme.surface.withValues(alpha: 0.8)
                : Theme.of(context).cardColor,
          ),
          child: Text(
            "Cancel",
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySemiBold(context),
          ),
        ),
      ),
    );
  }
}
