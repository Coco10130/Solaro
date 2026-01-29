import 'package:flutter/material.dart';
import 'package:flutter_application/features/match/presentation/widgets/section_title_quick_add.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

class PartnerDetails extends StatefulWidget {
  const PartnerDetails({super.key});

  @override
  State<PartnerDetails> createState() => _PartnerDetailsState();
}

class _PartnerDetailsState extends State<PartnerDetails> {
  bool timeUnknown = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitleQuickAdd(title: "partner details"),
        const SizedBox(height: 16),
        _buildPartnerDetails(),
      ],
    );
  }

  Widget _buildPartnerDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          _buildTextFormField(PhosphorIconsRegular.user, "Partner's Name"),
          const SizedBox(height: 16),
          _buildTextFormField(PhosphorIconsRegular.calendarBlank, "Birth Date"),
          const SizedBox(height: 16),
          _buildTextFormField(PhosphorIconsRegular.clock, "Birth Time"),
          const SizedBox(height: 16),
          _buildTextFormField(PhosphorIconsRegular.mapPin, "Place of Birth"),
          const SizedBox(height: 16),
          _buildSwitchTimeUnknown(),
        ],
      ),
    );
  }

  Widget _buildTextFormField(IconData icon, String hintText) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.captionSemiBold.copyWith(
          color: AppColors.textTertiary,
        ),
        fillColor: AppColors.background,
        focusColor: AppColors.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        prefixIcon: Icon(icon, color: AppColors.textTertiary, size: 20),
      ),
    );
  }

  Widget _buildSwitchTimeUnknown() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: EdgeInsets.all(timeUnknown == false ? 0 : 12),
      decoration: BoxDecoration(
        color: timeUnknown
            ? AppColors.primary.withValues(alpha: 0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: timeUnknown
              ? AppColors.primary.withValues(alpha: 0.3)
              : Colors.transparent,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                PhosphorIconsRegular.clockCountdown,
                size: 20,
                color: timeUnknown ? AppColors.primary : AppColors.textTertiary,
              ),
              const SizedBox(width: 12),
              Text(
                'Time Unknown',
                style: AppTextStyles.bodySemiBold.copyWith(
                  color: timeUnknown
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: timeUnknown,
              onChanged: (bool value) {
                setState(() => timeUnknown = value);
              },
              activeThumbColor: AppColors.primary,
              activeTrackColor: AppColors.primary.withValues(alpha: 0.5),
              inactiveThumbColor: AppColors.textTertiary,
              inactiveTrackColor: AppColors.borderLight,
            ),
          ),
        ],
      ),
    );
  }
}
