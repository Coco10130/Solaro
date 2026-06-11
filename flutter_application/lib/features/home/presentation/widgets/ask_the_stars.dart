import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class AskTheStars extends StatefulWidget {
  final VoidCallback? onTap;
  final Function(String)? onSubmit;
  final bool asInput;
  final bool isLoading;
  final bool hasBorder;

  const AskTheStars({
    super.key,
    this.onTap,
    this.onSubmit,
    this.asInput = false,
    this.isLoading = false,
    this.hasBorder = false,
  });

  @override
  State<AskTheStars> createState() => _AskTheStarsState();
}

class _AskTheStarsState extends State<AskTheStars> {
  bool _isPressed = false;
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
      child: widget.asInput ? _buildInput(context) : _buildButton(context),
    );
  }

  Widget _buildButton(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: Row(
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: _buildAvatar(),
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
          FadeInRight(
            delay: const Duration(milliseconds: 100),
            child: Icon(
              PhosphorIcons.sparkle,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput(BuildContext context) {
    return Row(
      children: [
        _buildAvatar(),
        const SizedBox(width: 12),
        Expanded(
          child: TextFormField(
            enabled: !widget.isLoading,
            controller: _controller,
            style: AppTextStyles.bodyMedium(context),
            decoration: InputDecoration(
              hintText: 'Ask the stars ...',
              hintStyle: AppTextStyles.bodyMedium(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            onFieldSubmitted: (value) {
              if (value.trim().isNotEmpty && !widget.isLoading) {
                widget.onSubmit?.call(value.trim());
                _controller.clear();
              }
            },
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () {
            if (_controller.text.trim().isNotEmpty && !widget.isLoading) {
              widget.onSubmit?.call(_controller.text.trim());
              _controller.clear();
            }
          },
          child: widget.isLoading
              ? SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator.adaptive(strokeWidth: 1),
                )
              : Icon(
                  PhosphorIcons.paperPlaneRightFill,
                  color: Theme.of(context).colorScheme.primary,
                ),
        ),
      ],
    );
  }

  Widget _buildAvatar() {
    return Container(
      height: 32,
      width: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          image: Assets.images.askTheStarsImage.provider(),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
