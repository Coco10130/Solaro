import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/card_background.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CosmicTips extends StatelessWidget {
  final HomeState state;
  const CosmicTips({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final status = state.cosmicTipsStatus;
    final tips = state.cosmicTips;
    Widget body;

    switch (status) {
      case HomeStatus.loading:
        body = _loading();
        break;

      case HomeStatus.error:
        body = _error();
        break;

      case HomeStatus.success:
        if (tips == null || tips.isEmpty) {
          return const SizedBox.shrink();
        }
        body = _content(tips);
        break;

      default:
        return const SizedBox.shrink();
    }

    return CardBackground(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(children: [_header(), const SizedBox(height: 16), body]),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: const [
        FaIcon(FontAwesomeIcons.bullseye, color: Color(0xFF4EE0B8), size: 16),
        SizedBox(width: 6),
        Text(
          'Cosmic Tips for Today',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _loading() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _error() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 24),
      child: Text(
        'Failed to load cosmic tips',
        style: TextStyle(color: AppColors.textSecondary),
      ),
    );
  }

  Widget _content(List<CosmicTipsEntity> tips) {
    return Column(
      children: tips.map((e) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: cosmicTipsForTodayData(e.key, e.title, e.tip),
        );
      }).toList(),
    );
  }

  Widget cosmicTipsForTodayData(
    String key,
    String heading,
    String description,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color(key).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon(key), color: color(key)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                heading,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  IconData icon(String key) {
    switch (key) {
      case 'relationships':
        return Icons.favorite_outline;
      case 'work_finance':
        return Icons.apartment_outlined;
      default:
        return Icons.info_outline;
    }
  }

  Color color(String key) {
    switch (key) {
      case 'relationships':
        return Colors.green;
      case 'work_finance':
        return Colors.blue;
      default:
        return AppColors.primary;
    }
  }
}
