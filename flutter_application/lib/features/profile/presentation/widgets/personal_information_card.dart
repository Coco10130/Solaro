import 'package:flutter/widgets.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';
import 'package:flutter_application/features/profile/presentation/widgets/section_background.dart';
import 'package:flutter_application/features/profile/presentation/widgets/user_data.dart';
import 'package:flutter_application/core/utils/text_utils.dart';
import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class PersonalInformationCard extends StatelessWidget {
  final UserEntity user;
  const PersonalInformationCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final userDetails = user.userDetails!;
    return SectionBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personal Information',
            style: AppTextStyles.bodyMediumSemiBold.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          UserData(
            icon: PhosphorIcons.calendarBlank(PhosphorIconsStyle.bold),
            heading: "Birth Date",
            data: TimeUtils.formatDateLong(userDetails.birthDate ?? ""),
          ),
          // const SizedBox(height: 16),
          // UserData(
          //   icon: PhosphorIcons.clock(PhosphorIconsStyle.bold),
          //   heading: "Birth Time",
          //   data: userDetails.birthDate ?? "",
          // ),
          const SizedBox(height: 16),
          UserData(
            icon: PhosphorIcons.mapPin(PhosphorIconsStyle.bold),
            heading: "Birth Place",
            data: userDetails.birthPlace?.nameOfPlace ?? "",
          ),
          const SizedBox(height: 16),
          UserData(
            icon: PhosphorIcons.user(PhosphorIconsStyle.bold),
            heading: "Gender",
            data: TextUtils.capitalizeFirst(userDetails.gender ?? ""),
          ),
          const SizedBox(height: 16),
          UserData(
            icon: PhosphorIcons.heart(PhosphorIconsStyle.bold),
            heading: "Relationship Status",
            data: TextUtils.capitalizeFirst(
              userDetails.relationshipStatus ?? "",
            ),
          ),
        ],
      ),
    );
  }
}
