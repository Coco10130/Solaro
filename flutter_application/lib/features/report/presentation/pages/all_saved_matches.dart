import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/saved_matches_response_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/saved_matches_card.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class AllSavedMatches extends StatelessWidget {
  final List<SavedMatchesResponseEntity> item;

  const AllSavedMatches({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildAppBar(context),
            const SliverToBoxAdapter(child: SizedBox(height: 8)),
            _buildSavedMatchesList(),
            const SliverToBoxAdapter(child: SizedBox(height: 8)),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 56,
      collapsedHeight: 56,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: _buildAppBarContents(context),
    );
  }

  Widget _buildAppBarContents(BuildContext context) {
    return FadeInRight(
      delay: const Duration(milliseconds: 100),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Align(
                alignment: AlignmentGeometry.centerLeft,
                child: GestureDetector(
                  onTap: () {
                    context.pop(1);
                  },
                  child: Icon(PhosphorIconsRegular.caretLeft),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: Text(
                  'Saved Matches',
                  style: AppTextStyles.subHeadingSemiBold(context),
                ),
              ),
            ),
            Expanded(flex: 1, child: Container()),
          ],
        ),
      ),
    );
  }

  Widget _buildSavedMatchesList() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final savedMatches = item[index];
          return Padding(
            padding: EdgeInsets.only(bottom: index != item.length - 1 ? 16 : 0),
            child: GestureDetector(
              onTap: () {
                context.push('/saved-match-detail', extra: savedMatches);
              },
              child: SavedMatchesCard(
                index: index,
                totalScore: savedMatches.compatibilityData.summary.totalScore,
                createdAt: savedMatches.createdAt,
                summary: savedMatches.compatibilityData.summary,
                personB: savedMatches.personB,
              ),
            ),
          );
        }, childCount: item.length),
      ),
    );
  }
}
