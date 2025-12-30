import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/navigation/navigation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/navigation/navigation_event.dart';
import '../widgets/square_selection.dart';

class RelationshipStatusPage extends StatelessWidget {
  const RelationshipStatusPage({super.key});

  final List<Map<String, dynamic>> relationshipStatuses = const [
    {'label': "Single", 'icon': Icons.favorite_outline_rounded},
    {'label': "In-Relationship", 'icon': Icons.handshake_outlined},
    {'label': "Cohabitants", 'icon': Icons.house_siding_rounded},
    {'label': "Complicated", 'icon': Icons.psychology_outlined},
    {'label': "Married", 'icon': Icons.diamond_outlined},
    {'label': "Separated", 'icon': Icons.heart_broken_outlined},
    {'label': "Engaged", 'icon': Icons.celebration_outlined},
    {'label': "Divorce", 'icon': Icons.link_off},
    {'label': "Widowed", 'icon': Icons.healing_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBloc, NavigationState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            Text(
              "Which word best describes your relationship status?",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            Expanded(
              child: relationshipStatus(context, state.relationshipStatus),
            ),
            const SizedBox(height: 24),
          ],
        );
      },
    );
  }

  Widget relationshipStatus(
    BuildContext context,
    String selectedRelationshipStatus,
  ) {
    return Center(
      child: Wrap(
        spacing: 16,
        runSpacing: 32,
        alignment: WrapAlignment.center,
        children: relationshipStatuses.map((status) {
          final label = status['label'];
          final icon = status['icon'];
          final isSelected = selectedRelationshipStatus == label;

          return GestureDetector(
            onTap: () {
              context.read<NavigationBloc>().add(
                SelectRelationshipStatusEvent(label),
              );
            },
            child: SizedBox(
              width: (MediaQuery.of(context).size.width - 48 - 32) / 3,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SquareSelection(icon: icon, isSelected: isSelected),
                  const SizedBox(height: 12),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: isSelected
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                    child: Text(label, textAlign: TextAlign.center),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
