import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CustomInputField extends StatefulWidget {
  final String hintText;
  final bool isPassword;
  final Function(String)? onChanged;
  final String? errorText;

  const CustomInputField({
    super.key,
    required this.hintText,
    this.isPassword = false,
    this.onChanged,
    this.errorText,
  });

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField>
    with SingleTickerProviderStateMixin {
  bool _obscureText = true;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    if (!widget.isPassword) _obscureText = false;

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.8).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 0.5).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    _animationController.forward().then((_) {
      setState(() {
        _obscureText = !_obscureText;
      });
      _animationController.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: widget.onChanged,
      obscureText: _obscureText,
      decoration: InputDecoration(
        hintText: widget.hintText,
        errorText: widget.errorText,
        hintStyle: AppTextStyles.bodySemiBold(
          context,
        ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).dividerColor),
        ),

        suffixIcon: widget.isPassword
            ? IconButton(
                icon: AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Transform.rotate(
                        angle: _rotationAnimation.value * 3.14159,
                        child: Icon(
                          _obscureText
                              ? PhosphorIcons.eyeClosed(PhosphorIconsStyle.bold)
                              : PhosphorIcons.eye(PhosphorIconsStyle.bold),
                          color: Theme.of(context).colorScheme.onTertiary,
                          size: 20,
                        ),
                      ),
                    );
                  },
                ),
                onPressed: _togglePasswordVisibility,
              )
            : null,
      ),
    );
  }
}
