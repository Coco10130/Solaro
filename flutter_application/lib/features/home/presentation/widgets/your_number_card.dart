import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/home/presentation/bloc/personal_number/personal_number_state.dart';

class YourNumberCard extends StatelessWidget {
  final PersonalNumberState state;

  const YourNumberCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned(
              right: -30,
              top: 0,
              bottom: -10,
              child: Center(
                child: Text(
                  state.personalNumberEntity?.personalNumber.toString() ?? '0',
                  style: AppTextStyles.captionBold(context).copyWith(
                    fontSize: 180,
                    height: 0.9,
                    color: Theme.of(context).disabledColor,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Your Number',
                        style: AppTextStyles.bodyMedium(context),
                      ),
                      const Spacer(),
                      Text(
                        '#',
                        style: AppTextStyles.bodyMedium(context).copyWith(
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      ElasticIn(
                        delay: const Duration(milliseconds: 100),
                        child: Text(
                          state.personalNumberEntity?.personalNumber
                                  .toString() ??
                              '0',
                          style: AppTextStyles.headingBold(context).copyWith(
                            fontSize: 56,
                            height: 0.9,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.personalNumberEntity?.title ?? 'Loading ...',
                            style: AppTextStyles.bodyMedium(context).copyWith(
                              color: Theme.of(context).colorScheme.onSecondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            state.personalNumberEntity?.summary ??
                                'Loading ..  .',
                            style: AppTextStyles.bodyMedium(context).copyWith(
                              color: Theme.of(context).colorScheme.onSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
