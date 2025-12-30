import 'package:flutter/material.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_state.dart';
import 'package:flutter_application/features/home/presentation/widgets/natal_summary_card.dart';

class ExplorePage extends StatelessWidget {
  final HomeState state;
  const ExplorePage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          NatalSummaryCard(natalSummaryEntity: state.natalSummaryEntity),
        ],
      ),
    );
  }
}
