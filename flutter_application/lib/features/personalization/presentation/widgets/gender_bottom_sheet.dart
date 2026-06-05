import 'package:flutter/material.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class GenderData {
  final String label;
  final IconData icon;
  final MaterialColor color;

  GenderData({required this.label, required this.icon, required this.color});
}

class GenderBottomSheet extends StatelessWidget {
  final TextEditingController controller;

  const GenderBottomSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final List<GenderData> genders = [
      GenderData(
        label: 'male',
        icon: PhosphorIconsRegular.genderMale,
        color: Colors.blue,
      ),
      GenderData(
        label: 'female',
        icon: PhosphorIconsRegular.genderFemale,
        color: Colors.pink,
      ),
      GenderData(
        label: 'non-binary',
        icon: PhosphorIconsRegular.genderNonbinary,
        color: Colors.purple,
      ),
      GenderData(
        label: 'prefer not to say',
        icon: PhosphorIconsRegular.minusCircle,
        color: Colors.grey,
      ),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Select Gender', style: AppTextStyles.subHeadingBold(context)),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: genders.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return _buildGenderCard(context, genders[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGenderCard(BuildContext context, GenderData data) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context, data.label);
      },
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.light
                  ? data.color.shade50
                  : Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(data.icon, color: data.color.shade700, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Text(
            data.label.capitalize(),
            style: AppTextStyles.bodySemiBold(context),
          ),
          const Spacer(),
          controller.text == data.label
              ? Icon(
                  PhosphorIconsFill.checkCircle,
                  color: Theme.of(context).colorScheme.tertiary,
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
