import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/presentation/ui/card_background.dart';
import '../../../auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';

class HomeHeader extends StatelessWidget {
  final GetCurrentUserDataState state;

  const HomeHeader({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEE, MMMM d, yyyy').format(DateTime.now());
    final userName = state.user?.fullName ?? 'User';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, $userName! ✨',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                today,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        CardBackground(
          radius: 300,
          child: const Padding(
            padding: EdgeInsets.fromLTRB(12, 11, 12, 13),
            child: Icon(
              Icons.notifications_outlined,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
