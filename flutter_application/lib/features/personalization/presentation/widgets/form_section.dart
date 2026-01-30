import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_text_form_field.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class FormSection extends StatelessWidget {
  const FormSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),

        _buildForm(
          "username",
          "Username",
          PhosphorIconsRegular.userCircle,
          PhosphorIconsRegular.user,
          null,
        ),
        const SizedBox(height: 24),

        _buildForm(
          "date of birth",
          "Date of Birth",
          PhosphorIconsRegular.calendar,
          PhosphorIconsRegular.calendarBlank,
          PersonalizationTextFormFieldType.date,
        ),
        const SizedBox(height: 24),

        _buildForm(
          "time of birth",
          "Time of Birth",
          PhosphorIconsRegular.clock,
          PhosphorIconsRegular.clock,
          PersonalizationTextFormFieldType.time,
        ),
        const SizedBox(height: 24),

        _buildForm(
          "place of birth",
          "Place of Birth",
          PhosphorIconsRegular.mapPin,
          PhosphorIconsRegular.magnifyingGlass,
          null,
        ),
        const SizedBox(height: 24),

        _buildForm(
          "gender",
          "Gender",
          PhosphorIconsRegular.genderIntersex,
          PhosphorIconsRegular.genderIntersex,
          PersonalizationTextFormFieldType.gender,
        ),
        const SizedBox(height: 24),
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
            onTap: () {},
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

  Widget _buildForm(
    String label,
    String hintText,
    IconData prefixIcon,
    IconData suffixIcon,
    PersonalizationTextFormFieldType? type,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(
          label,
          showIDontKnow: label == "time of birth" ? true : false,
        ),
        const SizedBox(height: 8),
        PersonalizationTextFormField(
          hintText: hintText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          type: type,
        ),
      ],
    );
  }
}
