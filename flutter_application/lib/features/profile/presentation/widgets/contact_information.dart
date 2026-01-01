import 'package:flutter/widgets.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';
import 'package:flutter_application/features/profile/presentation/widgets/section_background.dart';
import 'package:flutter_application/features/profile/presentation/widgets/user_data.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ContactInformation extends StatelessWidget {
  final UserEntity user;

  const ContactInformation({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final userDetails = user.userDetails!;
    return SectionBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact Information',
            style: AppTextStyles.bodyMediumSemiBold.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          UserData(
            icon: PhosphorIcons.envelope(PhosphorIconsStyle.bold),
            heading: "Email",
            data: user.userEmail ?? "",
          ),
          const SizedBox(height: 16),
          UserData(
            icon: PhosphorIcons.phone(PhosphorIconsStyle.bold),
            heading: "Phone",
            data:
                userDetails.contactNumber ?? "Verify your contact number first",
          ),
        ],
      ),
    );
  }
}
