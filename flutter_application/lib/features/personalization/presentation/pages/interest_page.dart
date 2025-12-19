import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/widget/interest_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InterestPage extends StatefulWidget {
  const InterestPage({super.key});

  @override
  State<InterestPage> createState() => _InterestPageState();
}

class _InterestPageState extends State<InterestPage> {
  static final List<String> interest = [
    'Money',
    'Business',
    'Family',
    'Career',
    'Other',
  ];

  final Set<String> selectedInterests = {};

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonalizationBloc, PersonalizationState>(
      builder: (context, state) {
        return Container(child: body(state));
      },
    );
  }

  Widget body(PersonalizationState state) {
    return Column(
      children: [
        Text(
          "What interest you most in life?",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: Center(
            child: GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // number of columns
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 3,
              ),
              itemCount: interest.length,
              itemBuilder: (context, index) {
                final item = interest[index];
                final isSelected = state.selectedInterest.contains(item);
                return InterestCard(
                  interest: item,
                  isSelected: isSelected,
                  onTap: () {
                    context.read<PersonalizationBloc>().add(
                      SelectInterestEvent(item),
                    );
                  },
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
