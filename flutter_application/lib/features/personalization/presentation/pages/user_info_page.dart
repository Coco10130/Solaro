import 'package:flutter/material.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/form_section.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_header.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class UserInfoPage extends StatelessWidget {
  const UserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              PersonalizationHeader(
                heading: "Your cosmic\nblueprint",
                subheading:
                    "To map your unique chart, we need to know exactly when and where you began your journey.",
              ),
              FormSection(),
              _buildSecurityMessage(context),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSecurityMessage(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            PhosphorIconsRegular.shieldCheck,
            color: Theme.of(context).colorScheme.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "Your birth data is kept private and is only used to calculate your astrological chart.",
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
