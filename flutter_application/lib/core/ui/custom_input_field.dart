import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/secondary_button_background.dart';

class CustomInputField extends StatelessWidget {
  final String hintText;
  final Icon? leftIcon;
  final Icon? rightIcon;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  const CustomInputField({
    super.key,
    required this.hintText,
    this.leftIcon,
    this.rightIcon,
    this.controller,
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SecondaryButtonBackground(
      leftPad: 0,
      rightPad: 0,
      topPad: 0,
      bottomPad: 0,
      child: TextFormField(
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
        decoration: InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(500)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(500),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(500),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          prefixIcon: leftIcon,
          suffixIcon: rightIcon,
        ),
      ),
    );
  }
}
