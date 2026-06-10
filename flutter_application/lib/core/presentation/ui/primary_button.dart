import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';

class PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  final Icon? icon;
  final bool isIconRight;
  final bool isDisabled;
  final double radius;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.isDisabled = false,
    this.radius = 500,
    this.isIconRight = false,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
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
            color: disabled
                ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.4)
                : _isPressed
                ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.8)
                : Theme.of(context).colorScheme.primary,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null && !widget.isIconRight) ...[
                widget.icon!,
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySemiBold(context).copyWith(
                  color: Colors.white.withValues(alpha: disabled ? 0.6 : 1.0),
                ),
              ),
              if (widget.isIconRight) ...[
                const SizedBox(width: 8),
                widget.icon!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
