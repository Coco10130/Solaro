import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/features/connect/presentation/widgets/key_insights_card.dart';
import 'package:flutter_application/features/connect/presentation/widgets/result_match.dart';
import 'package:flutter_application/features/connect/presentation/widgets/result_pictures_card.dart';

class CompatibilityResultPage extends StatelessWidget {
  const CompatibilityResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.main,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Header(
                title: 'Compatibility Result',
                showBackButton: true,
                fontSize: 16,
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            ResultPicturesCard(),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            ResultMatch(),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: SectionTitle(title: 'Key Insights')),
            SliverToBoxAdapter(child: const SizedBox(height: 16)),
            _keyInsights(),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _keyInsights() {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: KeyInsightsCard(),
        );
      }, childCount: 4),
    );
  }
}
