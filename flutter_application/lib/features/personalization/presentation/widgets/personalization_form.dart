import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import 'personalization_text_form_field.dart';

class PersonalizationForm extends StatelessWidget {
  final String label;
  final String hintText;
  final IconData prefixIcon;
  final IconData suffixIcon;
  final PersonalizationTextFormFieldType? type;
  final String value;
  final ValueChanged<String> onChanged;

  const PersonalizationForm({
    super.key,
    required this.label,
    required this.hintText,
    required this.prefixIcon,
    required this.suffixIcon,
    this.type,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, showIDontKnow: label == "time of birth"),
        const SizedBox(height: 8),
        PersonalizationTextFormField(
          hintText: hintText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          type: type,
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildLabel(String label, {bool showIDontKnow = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label.toUpperCase(),
              style: AppTextStyles.captionBold.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (label == "time of birth") {}
            },
            child: Text(
              showIDontKnow ? "I don't know" : '',
              style: AppTextStyles.captionMedium.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
