import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/notification_button.dart';
import 'package:intl/intl.dart';

import '../../../auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';

class HomeHeader extends StatelessWidget {
  final GetCurrentUserDataState state;

  const HomeHeader({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEE, MMMM d, yyyy').format(DateTime.now());
    final userName = state.user?.userName ?? state.user?.fullName ?? "Guest";

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, $userName! ✨',
                style: AppTextStyles.heading3.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(today, style: AppTextStyles.bodyMedium),
            ],
          ),
        ),
        const SizedBox(width: 16),
        NotificationButton(),
      ],
    );
  }
}
