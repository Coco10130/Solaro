import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/custom_loading_indicator.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';
import 'package:flutter_application/features/connect/presentation/bloc/save_compatibility_match/save_compatibility_match_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/save_compatibility_match/save_compatibility_match_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/save_compatibility_match/save_compatibility_match_state.dart';
import 'package:flutter_application/features/connect/presentation/widgets/buttons.dart';
import 'package:flutter_application/features/connect/presentation/widgets/cosmic_card.dart';
import 'package:flutter_application/features/connect/presentation/widgets/key_highlights_section.dart';
import 'package:flutter_application/features/connect/presentation/widgets/key_insights_card.dart';
import 'package:flutter_application/features/connect/presentation/widgets/result_match.dart';
import 'package:flutter_application/features/connect/presentation/widgets/result_pictures_card.dart';
import 'package:flutter_application/features/connect/presentation/widgets/unlock_full_potential_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/snackbar.dart';

class CompatibilityResultPage extends StatelessWidget {
  final CheckCompatibilityResponseEntity response;

  const CompatibilityResultPage({super.key, required this.response});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SaveCompatibilityMatchBloc>(),
      child:
          BlocConsumer<SaveCompatibilityMatchBloc, SaveCompatibilityMatchState>(
            listener: (context, state) {
              _buildListener(context, state);
            },
            builder: (context, state) {
              return _buildScaffold(context, state);
            },
          ),
    );
  }

  void _buildListener(BuildContext context, SaveCompatibilityMatchState state) {
    if (state.status == SaveCompatibilityMatchStateStatus.failed) {
      snackBar(
        context,
        state.errorMessage ?? "Error",
        type: SnackbarType.error,
      );
    } else if (state.status == SaveCompatibilityMatchStateStatus.success) {
      snackBar(
        context,
        "Successfully save the match",
        type: SnackbarType.success,
      );
    }
  }

  Widget _buildScaffold(
    BuildContext context,
    SaveCompatibilityMatchState state,
  ) {
    final isLoading = state.status == SaveCompatibilityMatchStateStatus.loading;
    return Scaffold(
      body: Stack(
        children: [
          AbsorbPointer(absorbing: isLoading, child: _buildBody(context)),
          if (isLoading)
            Positioned.fill(
              child: Container(
                alignment: Alignment.center,
                color: AppColors.background.withValues(alpha: 0.5),
                child: const CustomLoadingIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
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
            ResultPicturesCard(person: response),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            ResultMatch(summary: response.compatibilityData.summary),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: SectionTitle(title: 'Key Insights')),
            SliverToBoxAdapter(child: const SizedBox(height: 16)),
            _keyInsights(),
            SliverToBoxAdapter(child: const SizedBox(height: 8)),
            KeyHighlightsSection(
              keyHighlights: response.compatibilityData.keyHighlights,
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            CosmicCard(cosmicTip: response.compatibilityData.cosmicTip),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            UnlockFullPotentialCard(),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            Buttons(
              onTap: () {
                context.read<SaveCompatibilityMatchBloc>().add(
                  SaveCompatibilityEvent(
                    cachedResultId: response.cachedResultId,
                  ),
                );
              },
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _keyInsights() {
    final scoreList = [
      {
        'score': response.compatibilityData.scores.loveEmotional,
        'type': KeyInsightsCardType.love,
      },
      {
        'score': response.compatibilityData.scores.communication,
        'type': KeyInsightsCardType.communication,
      },
      {
        'score': response.compatibilityData.scores.chemistry,
        'type': KeyInsightsCardType.chemistry,
      },
      {
        'score': response.compatibilityData.scores.longTerm,
        'type': KeyInsightsCardType.longTermPotential,
      },
    ];
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final item = scoreList[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: KeyInsightsCard(
            scores: response.compatibilityData.scores,
            score: item['score'] as ScoreDetailEntity,
            type: item['type'] as KeyInsightsCardType,
          ),
        );
      }, childCount: scoreList.length),
    );
  }
}
