import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_state.dart';

class UserDataCard extends StatelessWidget {
  const UserDataCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CurrentUserBloc, CurrentUserState>(
      listener: (context, currentUserState) {},
      builder: (context, currentUserState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [_buildDatePlaceTime(context, currentUserState)],
        );
      },
    );
  }

  Widget _buildDatePlaceTime(
    BuildContext context,
    CurrentUserState currentUserState,
  ) {
    final userDetails = currentUserState.userEntity?.userDetails;
    final birthPlaceName = userDetails?.birthPlace.name ?? "Loading ...";
    String initials = birthPlaceName
        .split(' ')
        .where((word) => word.isNotEmpty)
        .take(2)
        .map((word) => word[0].toUpperCase())
        .join();

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryDefault,
          ),
          child: Center(
            child: Text(
              initials,
              style: AppTextStyles.subHeadingSemiBold.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                birthPlaceName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.subHeadingSemiBold,
              ),
              Text(
                "${userDetails?.birthDate.toReadableDate().toUpperCase()}",
                style: AppTextStyles.captionSemiBold,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
