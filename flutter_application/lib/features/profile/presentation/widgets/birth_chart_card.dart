import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/utils/icon_utils.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_state.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BirthChartCard extends StatelessWidget {
  const BirthChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return SliverToBoxAdapter(
          child: CardBackground(
            stroke: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _buildBuilder(state),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBuilder(HomeState state) {
    if (state.natalSummaryStatus == HomeStateStatus.loading) {
      return Center(child: CircularProgressIndicator.adaptive());
    } else if (state.natalSummaryStatus == HomeStateStatus.success) {
      return _buildContents(state);
    } else if (state.natalSummaryStatus == HomeStateStatus.failed) {
      return Center(child: Text("Server error unexpected"));
    } else {
      return SizedBox.shrink();
    }
  }

  Widget _buildContents(HomeState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _headerSection(state),
        const SizedBox(height: 24),
        _attributesSection(state),
        const SizedBox(height: 16),
        _descriptionSection(),
      ],
    );
  }

  Widget _headerSection(HomeState state) {
    return Row(
      children: [
        Container(
          height: 48,
          width: 48,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            shape: BoxShape.circle,
          ),
          child: IconUtils.getSignIcon(state.natalSummaryEntity?.sign),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                state.natalSummaryEntity?.title ?? 'Your Rising Sign',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                state.natalSummaryEntity?.subtitle ?? 'Sun • Moon',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Container(
          height: 24,
          width: 24,
          decoration: BoxDecoration(shape: BoxShape.circle),
          child: Image(image: Assets.images.moon.provider()),
        ),
      ],
    );
  }

  Widget _attributesSection(HomeState state) {
    return Row(
      children: [
        _attributesCardSection(
          'Element',
          state.natalSummaryEntity?.element ?? '--',
        ),
        const SizedBox(width: 16),
        _attributesCardSection(
          'Ruling Planet',
          state.natalSummaryEntity?.rulingPlanet ?? '--',
        ),
        const SizedBox(width: 16),
        _attributesCardSection(
          'Quality',
          state.natalSummaryEntity?.quality ?? '--',
        ),
      ],
    );
  }

  Widget _attributesCardSection(String title, String info) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              info,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _descriptionSection() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        "Pisces Rising gives you a dreamy, compassionate aura. You're intuitive and empathetic, often sensing others' emotions deeply. Your artistic nature shines through in everything you do.",
        style: TextStyle(color: AppColors.textSecondary),
      ),
    );
  }
}
