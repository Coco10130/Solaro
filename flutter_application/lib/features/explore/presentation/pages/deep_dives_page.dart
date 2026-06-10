import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/primary_button.dart';
import '../../domain/entity/deep_dives_entity.dart';

class DeepDivesPage extends StatelessWidget {
  final DeepDivesEntity item;

  const DeepDivesPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final data = _getPageData(item.type);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      bottomNavigationBar: _buildBottomBar(context),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            elevation: 0,
            scrolledUnderElevation: 0,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: Icon(
                Theme.of(context).platform == TargetPlatform.iOS
                    ? PhosphorIconsBold.caretLeft
                    : PhosphorIconsBold.arrowLeft,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildHero(context, data),
                const SizedBox(height: 32),
                _buildSectionTitle(context, "What You'll Discover"),
                const SizedBox(height: 16),
                _buildFeatures(context, data),
                const SizedBox(height: 32),
                _buildSectionTitle(context, "Sample Reading"),
                const SizedBox(height: 16),
                _buildPreview(context, data),
                const SizedBox(height: 32),
                _buildSectionTitle(context, "Why This Matters"),
                const SizedBox(height: 12),
                Text(
                  data.whyItMatters,
                  style: AppTextStyles.bodyRegular(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ── Hero ──────────────────────────────────────────────────────────────────

  Widget _buildHero(BuildContext context, _DeepDivePageData data) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Theme.of(context).cardColor,
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon pill
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _getIconColor(data.title),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(data.icon, size: 28, color: Colors.white),
          ),
          const SizedBox(height: 20),

          Text(data.title, style: AppTextStyles.headingBold(context)),
          const SizedBox(height: 10),

          Text(
            data.description,
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
          const SizedBox(height: 20),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              'Personalized',
              'Lifetime Access',
              'Instant Delivery',
            ].map((label) => _chip(context, label)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _chip(BuildContext context, String label) {
    final primary = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: primary.withValues(alpha: 0.08),
        border: Border.all(color: primary.withValues(alpha: 0.2)),
      ),
      child: Text(
        label,
        style: AppTextStyles.captionSemiBold(context).copyWith(color: primary),
      ),
    );
  }

  // ── Section title ─────────────────────────────────────────────────────────

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(title, style: AppTextStyles.headingMedium(context));
  }

  // ── Features ──────────────────────────────────────────────────────────────

  Widget _buildFeatures(BuildContext context, _DeepDivePageData data) {
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: List.generate(data.features.length, (i) {
          final isLast = i == data.features.length - 1;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: primary.withValues(alpha: 0.1),
                      ),
                      child: Icon(Icons.check, color: primary, size: 13),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        data.features[i],
                        style: AppTextStyles.bodyRegular(context),
                      ),
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Divider(
                  height: 0,
                  thickness: 0.5,
                  indent: 16,
                  endIndent: 16,
                  color: Theme.of(context).dividerColor,
                ),
            ],
          );
        }),
      ),
    );
  }

  // ── Preview / Sample reading ──────────────────────────────────────────────

  Widget _buildPreview(BuildContext context, _DeepDivePageData data) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Visible excerpt
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Text(
                        'Preview',
                        style: AppTextStyles.captionSemiBold(context).copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  data.preview,
                  style: AppTextStyles.bodyRegular(context).copyWith(
                    color: Theme.of(context).colorScheme.onSecondary,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          // Locked content with blur
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            child: Stack(
              children: [
                ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _shimmerLine(context, double.infinity),
                        const SizedBox(height: 8),
                        _shimmerLine(context, double.infinity),
                        const SizedBox(height: 8),
                        _shimmerLine(context, 200),
                        const SizedBox(height: 16),
                        _shimmerLine(context, double.infinity),
                        const SizedBox(height: 8),
                        _shimmerLine(context, 240),
                      ],
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Theme.of(context).cardColor.withValues(alpha: 0.4),
                          Theme.of(context).cardColor.withValues(alpha: 0.95),
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          PhosphorIcons.lockSimple,
                          color: Theme.of(context).colorScheme.primary,
                          size: 22,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Full reading locked',
                          style: AppTextStyles.captionSemiBold(context)
                              .copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSecondary,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _shimmerLine(BuildContext context, double width) {
    return Container(
      width: width,
      height: 12,
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.onSecondary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  // ── Bottom bar ────────────────────────────────────────────────────────────

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PrimaryButton(
              label: 'Unlock Report  ·  ${item.price}',
              onTap: () {},
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // ── Data ──────────────────────────────────────────────────────────────────

  _DeepDivePageData _getPageData(DeepDiveType type) {
    switch (type) {
      case DeepDiveType.career:
        return _DeepDivePageData(
          title: 'Career & Vocation',
          icon: PhosphorIcons.briefcase,
          description:
              'Discover your natural talents, ideal career paths, and long-term professional potential written in the stars.',
          preview:
              'Your Midheaven in Capricorn suggests a path built on leadership, steady achievement, and earned authority. Saturn\'s influence points to long-term success through discipline rather than shortcuts.',
          whyItMatters:
              'Understanding your professional strengths through astrology can help you make better career decisions, recognize the right timing for opportunities, and align your work with your natural talents — so you\'re not just working hard, but working in the right direction.',
          features: [
            'Midheaven & 10th House Analysis',
            'Natural Career Strengths',
            'Leadership & Management Style',
            'Hidden Talents & Untapped Potential',
            'Financial Patterns & Wealth Timing',
            'Best Career Timing Windows',
          ],
        );

      case DeepDiveType.karmic:
        return _DeepDivePageData(
          title: 'Karmic Lessons',
          icon: PhosphorIcons.arrowClockwise,
          description:
              'Explore the deep soul patterns, recurring lessons, and the purpose your chart suggests you came here to fulfill.',
          preview:
              'Your Saturn in the 12th house highlights themes of solitude, hidden fears, and the karmic work of learning to trust yourself. The South Node in Taurus points to past-life patterns of over-attachment to security.',
          whyItMatters:
              'Recognizing the recurring patterns in your life — relationships, career, emotional cycles — allows you to move forward with greater awareness and break free from loops that no longer serve your growth.',
          features: [
            'Saturn Placement & Life Lessons',
            'North Node Soul Purpose',
            'South Node Past Patterns',
            'Karmic Relationship Dynamics',
            'Shadow Traits & Growth Areas',
            'Soul Evolution Timeline',
          ],
        );

      case DeepDiveType.health:
        return _DeepDivePageData(
          title: 'Vitality & Wellness',
          icon: PhosphorIcons.heartbeat,
          description:
              'Explore your energetic strengths, stress patterns, and wellness themes through the lens of your birth chart.',
          preview:
              'Your 6th house emphasis and Virgo placements suggest that routine, clean eating, and nervous system care are central to your wellbeing. Periods of Mercury retrograde may coincide with lower energy and a need for rest.',
          whyItMatters:
              'This report provides wellness-oriented astrological insights to help you understand your natural energy rhythms. It is not medical advice — but it can help you tune into your body\'s cycles with more awareness.',
          features: [
            'Natal Energy & Vitality Patterns',
            'Stress Tendencies & Triggers',
            'Rest & Recovery Cycles',
            'Emotional & Mental Wellbeing',
            'Seasonal Health Rhythms',
            'Wellness Themes by House',
          ],
        );
    }
  }

  MaterialColor _getIconColor(String heading) {
    switch (heading) {
      case "Career & Vocation":
        return Colors.green;
      case "Karmic Lessons":
        return Colors.blue;
      case "Vitality & Wellness":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

class _DeepDivePageData {
  final String title;
  final String description;
  final String preview;
  final String whyItMatters;
  final IconData icon;
  final List<String> features;

  const _DeepDivePageData({
    required this.title,
    required this.description,
    required this.preview,
    required this.whyItMatters,
    required this.icon,
    required this.features,
  });
}
