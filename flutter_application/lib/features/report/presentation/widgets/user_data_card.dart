import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/presentation/ui/loading/custom_shimmer.dart';
import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_state.dart';

class UserDataCard extends StatelessWidget {
  const UserDataCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CurrentUserBloc, CurrentUserState>(
      listener: (context, currentUserState) {},
      builder: (context, currentUserState) {
        return GestureDetector(
          onTap: () {
            context.push('/profile');
          },
          child: currentUserState.status == CurrentUserStateStatus.success
              ? _buildDatePlaceTime(context, currentUserState)
              : currentUserState.status == CurrentUserStateStatus.loading
              ? _buildLoading(context)
              : const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildDatePlaceTime(
    BuildContext context,
    CurrentUserState currentUserState,
  ) {
    final userDetails = currentUserState.userEntity?.userDetails;
    final birthPlaceName =
        userDetails?.birthPlace.name ?? "Please try again later";

    return Row(
      children: [
        _buildUserImage(context, currentUserState),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                birthPlaceName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.subHeadingSemiBold(context),
              ),
              const SizedBox(height: 4),
              Text(
                userDetails?.birthDate.toReadableDate().toUpperCase() ?? "N/A",
                style: AppTextStyles.captionSemiBold(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUserImage(
    BuildContext context,
    CurrentUserState currentUserState,
  ) {
    final userImage = currentUserState.userEntity?.userImage;
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).colorScheme.surface,
        image: userImage != null
            ? DecorationImage(image: NetworkImage(userImage), fit: BoxFit.cover)
            : null,
      ),
      child: currentUserState.userEntity?.userImage == null
          ? Icon(
              PhosphorIcons.user,
              size: 14,
              color: Theme.of(context).colorScheme.onSecondary,
            )
          : null,
    );
  }

  Widget _buildLoading(BuildContext context) {
    return Row(
      children: [
        CustomShimmer(width: 48, height: 48, radius: 500),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomShimmer(
              width: MediaQuery.of(context).size.width * 0.75,
              height: 20,
              radius: 500,
            ),
            const SizedBox(height: 8),
            CustomShimmer(
              width: MediaQuery.of(context).size.width * 0.25,
              height: 20,
              radius: 500,
            ),
          ],
        ),
      ],
    );
  }
}
