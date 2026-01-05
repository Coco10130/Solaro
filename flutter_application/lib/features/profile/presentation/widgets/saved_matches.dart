import 'package:flutter/widgets.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/profile/presentation/bloc/get_saved_compatibility/get_saved_compatibility_state.dart';
import 'package:flutter_application/features/profile/presentation/widgets/save_compatibility_card.dart';
import 'package:flutter_application/features/profile/presentation/widgets/section_background.dart';
import 'package:go_router/go_router.dart';

class SavedMatches extends StatelessWidget {
  final GetSavedCompatibilityState getSavedCompatibilityState;

  const SavedMatches({super.key, required this.getSavedCompatibilityState});

  @override
  Widget build(BuildContext context) {
    return SectionBackground(child: _buildBody(context));
  }

  Widget _buildBody(BuildContext context) {
    final savedCompatibility = getSavedCompatibilityState.entity ?? [];
    final displayList = savedCompatibility.take(3).toList().reversed;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _sectionTitle(context),
        ...displayList.map((item) {
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: GestureDetector(
              onTap: () {},
              child: SaveCompatibilityCard(entity: item),
            ),
          );
        }),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Saved Matches',
            style: AppTextStyles.bodyMediumSemiBold.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),
          GestureDetector(
            onTap: () {
              context.push('/saved-matches');
            },
            child: Text(
              'See all',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
