import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../core/presentation/ui/loading/custom_shimmer.dart';
import '../../../auth/domain/entity/user_entity.dart';
import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_event.dart';
import '../../../auth/presentation/bloc/current_user/current_user_state.dart';

class UserDetails extends StatelessWidget {
  const UserDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CurrentUserBloc>()..add(GetCurrentUserEvent()),
      child: BlocBuilder<CurrentUserBloc, CurrentUserState>(
        builder: (context, state) {
          final user = state.userEntity?.userDetails;
          switch (state.status) {
            case CurrentUserStateStatus.failure:
            case CurrentUserStateStatus.loading:
              return _buildLoading(context);
            case CurrentUserStateStatus.success:
              return _buildBody(context, user);
            default:
              return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, UserDetailsEntity? user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          child: Text(
            user?.birthPlace.name ?? 'N/A',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.subHeadingBold(context),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          user?.birthDate.toReadableDate() ?? 'N/A',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bodyRegular(
            context,
          ).copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomShimmer(
          width: MediaQuery.of(context).size.width * 0.75,
          height: 20,
          radius: 500,
        ),
        const SizedBox(height: 4),
        CustomShimmer(
          width: MediaQuery.of(context).size.width * 0.25,
          height: 20,
          radius: 500,
        ),
      ],
    );
  }
}
