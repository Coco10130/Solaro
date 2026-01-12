import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/image_fallback.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';
import 'package:flutter_application/features/connect/presentation/widgets/heart_icon.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ResultPicturesCard extends StatelessWidget {
  final CheckCompatibilityResponseEntity person;
  const ResultPicturesCard({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _userPictures(person.personA),
          const SizedBox(width: 24),
          HeartIcon(padding: 16),
          const SizedBox(width: 24),
          _userPictures(person.personB),
        ],
      ),
    );
  }

  Widget _userPictures(PersonDataEntity person) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 120,
          width: 120,
          decoration: BoxDecoration(
            color: AppColors.card,
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: person.image != null && person.image!.isNotEmpty
                ? Image.network(
                    person.image!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return ImageFallback(icon: PhosphorIcons.info());
                    },
                  )
                : ImageFallback(icon: PhosphorIcons.info()),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          person.name ?? "Guest",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
