import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/card_background.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:intl/intl.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEEE, MMMM d, yyyy').format(DateTime.now());

    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (prev, curr) => prev.user != curr.user,
      builder: (context, state) {
        final userName = state.user?.userName ?? 'Guest';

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
      },
    );
  }
}
