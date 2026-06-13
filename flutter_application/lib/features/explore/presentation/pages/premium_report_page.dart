import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/auth/presentation/bloc/current_user/current_user_event.dart';
import 'package:flutter_application/features/explore/presentation/widgets/checkout_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_state.dart';
import '../widgets/light_radius.dart';

class PremiumReportPage extends StatelessWidget {
  const PremiumReportPage({super.key});

  static const _included = [
    ('Career & Finances', PhosphorIconsRegular.briefcase),
    ('Love & Relationships', PhosphorIconsRegular.heart),
    ('Family & Friends', PhosphorIconsRegular.users),
    ('Personal Growth', PhosphorIconsRegular.sparkle),
    ('Key Opportunities', PhosphorIconsRegular.star),
    ('Challenges & Lessons', PhosphorIconsRegular.warning),
    ('Lucky Dates', PhosphorIconsRegular.calendarStar),
    ('Monthly Forecasts', PhosphorIconsRegular.moon),
  ];

  static const _highlights = [
    ('12-Month Breakdown', 'Detailed forecast for every month of 2026'),
    ('40+ Personalized Insights', 'Built from your exact birth chart data'),
    ('Planetary Transit Analysis', 'Jupiter, Saturn, Pluto & eclipse cycles'),
    ('Important Dates & Timing', 'Power days, lucky windows & caution periods'),
    ('Relationship Guidance', 'Compatibility shifts and key milestones'),
    ('Lifetime Access', 'One purchase, always yours to revisit'),
  ];

  static const _reviews = [
    (
      'Maria T.',
      'Libra',
      '"The January career prediction was almost too accurate. I was offered a promotion on the exact date mentioned."',
    ),
    (
      'James K.',
      'Scorpio',
      '"Worth every cent. I\'ve read generic horoscopes my whole life — this felt like someone actually read my chart."',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (context) => getIt<CurrentUserBloc>()..add(GetCurrentUserEvent()),
      child: BlocBuilder<CurrentUserBloc, CurrentUserState>(
        builder: (context, state) {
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
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildHero(context, isDark),
                      const SizedBox(height: 24),
                      _buildSectionTitle(context, "What's Included"),
                      const SizedBox(height: 16),
                      _buildIncludedGrid(context),
                      const SizedBox(height: 24),
                      _buildSectionTitle(context, "Personalized For You"),
                      const SizedBox(height: 16),
                      _buildPersonalizedSection(context, state),
                      const SizedBox(height: 24),
                      _buildSectionTitle(context, "Report Preview"),
                      const SizedBox(height: 16),
                      _buildPreviewCard(context),
                      const SizedBox(height: 24),
                      _buildSectionTitle(context, "Report Highlights"),
                      const SizedBox(height: 16),
                      _buildHighlights(context),
                      const SizedBox(height: 24),
                      _buildSectionTitle(context, "What People Are Saying"),
                      const SizedBox(height: 16),
                      _buildTestimonials(context),
                    ]),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── Hero ──────────────────────────────────────────────────────────────────

  Widget _buildHero(BuildContext context, bool isDark) {
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      clipBehavior: Clip.antiAlias,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: isDark ? const Color(0xFF200E35) : const Color(0xFFF3EEFF),
        border: Border.all(
          color: primary.withValues(alpha: isDark ? 0.2 : 0.15),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          LightRadius(top: -30, right: -30, size: 140),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPremiumBadge(context, isDark),
              const SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  style: AppTextStyles.headingBold(context).copyWith(
                    fontSize: 48,
                    fontStyle: FontStyle.italic,
                    height: 0.9,
                  ),
                  children: [
                    TextSpan(
                      text: '2026\n',
                      style: TextStyle(color: primary),
                    ),
                    TextSpan(
                      text: 'Year Ahead',
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF1A0A3C),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text(
                "A complete roadmap of your personal planetary shifts, relationship dynamics, career opportunities, and growth cycles — built from your birth chart.",
                style: AppTextStyles.bodyRegular(context).copyWith(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.6)
                      : const Color(0xFF1A0A3C).withValues(alpha: 0.55),
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildStatChip(context, '12 Months', isDark),
                  _buildStatChip(context, 'Personalized', isDark),
                  _buildStatChip(context, 'Lifetime Access', isDark),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumBadge(BuildContext context, bool isDark) {
    final primary = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: primary.withValues(alpha: 0.5)),
        color: primary.withValues(alpha: isDark ? 0.15 : 0.08),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 6,
            width: 6,
            decoration: BoxDecoration(shape: BoxShape.circle, color: primary),
          ),
          const SizedBox(width: 8),
          Text(
            'PREMIUM REPORT',
            style: AppTextStyles.captionBold(context).copyWith(color: primary),
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(BuildContext context, String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.1)
            : Colors.black.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: AppTextStyles.captionBold(context).copyWith(
          color: isDark
              ? Colors.white.withValues(alpha: 0.8)
              : const Color(0xFF1A0A3C).withValues(alpha: 0.7),
        ),
      ),
    );
  }

  // ── Section title ─────────────────────────────────────────────────────────

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(title, style: AppTextStyles.headingMedium(context));
  }

  // ── What's included ───────────────────────────────────────────────────────

  Widget _buildIncludedGrid(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final cardWidth = (MediaQuery.of(context).size.width - 56) / 2;

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: _included.map((item) {
        return SizedBox(
          width: cardWidth,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item.$2, color: primary, size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item.$1,
                    style: AppTextStyles.captionSemiBold(context),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Personalized ──────────────────────────────────────────────────────────

  Widget _buildPersonalizedSection(
    BuildContext context,
    CurrentUserState state,
  ) {
    final primary = Theme.of(context).colorScheme.primary;

    return Column(
      children: [
        GridView.count(
          shrinkWrap: true,
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2.0,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _infoCard(
              context,
              'Birth Date',
              state.userEntity?.userDetails?.birthDate.toReadableDate() ??
                  'Sep 12, 2003',
            ),
            _infoCard(context, 'Birth Time', 'N/A'),
            _infoCard(
              context,
              'Location',
              state.userEntity?.userDetails?.birthPlace.name ??
                  'San Vicente, PH',
            ),
            _infoCard(
              context,
              'Zodiac Sign',
              state.userEntity?.userDetails?.zodiacSign.capitalize() ??
                  'Virgo ♍',
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: primary.withValues(alpha: 0.15)),
          ),
          child: Row(
            children: [
              Icon(PhosphorIcons.sparkle, color: primary, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Every report is uniquely generated — no two are the same. Yours is calculated from the exact planetary positions at your birth.",
                  style: AppTextStyles.captionRegular(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoCard(BuildContext context, String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySemiBold(context),
          ),
        ],
      ),
    );
  }

  // ── Preview card ──────────────────────────────────────────────────────────

  Widget _buildPreviewCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Visible month
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'January 2026',
                      style: AppTextStyles.bodySemiBold(context),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'High energy',
                        style: AppTextStyles.captionRegular(
                          context,
                        ).copyWith(color: Colors.green.shade400, fontSize: 11),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  "Jupiter's transit through your 10th house brings rare career momentum this month. A conversation mid-January opens a door you've been waiting for. Trust your instincts around the 18th.",
                  style: AppTextStyles.bodyRegular(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: ['Career', 'Jupiter transit', 'Key date: Jan 18']
                      .map(
                        (t) => Container(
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
                            t,
                            style: AppTextStyles.captionRegular(context)
                                .copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontSize: 11,
                                ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),

          // Locked months with blur overlay
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            child: Stack(
              children: [
                // Blurred content
                ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: Column(
                      children: ['February 2026', 'March 2026']
                          .map(
                            (m) => Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.onSecondary
                                    .withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    m,
                                    style: AppTextStyles.bodySemiBold(context),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary
                                          .withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    width: 160,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary
                                          .withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),

                // Lock overlay
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Theme.of(context).cardColor.withValues(alpha: 0.3),
                          Theme.of(context).cardColor.withValues(alpha: 0.9),
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          PhosphorIcons.lockSimple,
                          color: Theme.of(context).colorScheme.primary,
                          size: 24,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '11 more months locked',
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

  // ── Highlights ────────────────────────────────────────────────────────────

  Widget _buildHighlights(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: List.generate(_highlights.length, (i) {
          final item = _highlights[i];
          final isLast = i == _highlights.length - 1;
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
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: primary.withValues(alpha: 0.1),
                      ),
                      child: Icon(Icons.check, color: primary, size: 14),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.$1,
                            style: AppTextStyles.captionSemiBold(context),
                          ),
                          Text(
                            item.$2,
                            style: AppTextStyles.captionRegular(context)
                                .copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSecondary,
                                  fontSize: 11,
                                ),
                          ),
                        ],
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

  // ── Testimonials ──────────────────────────────────────────────────────────

  Widget _buildTestimonials(BuildContext context) {
    return Column(
      children: [
        ..._reviews.map(
          (r) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '★★★★★',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 13,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  r.$3,
                  style: AppTextStyles.bodyRegular(context).copyWith(
                    color: Theme.of(context).colorScheme.onSecondary,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '— ${r.$1}, ${r.$2}',
                  style: AppTextStyles.captionRegular(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(child: _trustStat(context, '4.9', 'Avg rating')),
            const SizedBox(width: 12),
            Expanded(child: _trustStat(context, '12k+', 'Reports sold')),
            const SizedBox(width: 12),
            Expanded(child: _trustStat(context, '98%', 'Satisfaction')),
          ],
        ),
      ],
    );
  }

  Widget _trustStat(BuildContext context, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Text(value, style: AppTextStyles.headingMedium(context)),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTextStyles.captionRegular(context).copyWith(
              color: Theme.of(context).colorScheme.onSecondary,
              fontSize: 11,
            ),
          ),
        ],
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
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('\$29.99', style: AppTextStyles.headingBold(context)),
                    Text(
                      'One-time payment',
                      style: AppTextStyles.captionRegular(context).copyWith(
                        color: Theme.of(context).colorScheme.onSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: PrimaryButton(
                    label: 'Unlock Full Report',
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        useRootNavigator: true,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        barrierColor: Colors.black.withValues(alpha: 0.6),
                        builder: (context) => BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                          child: CheckoutSheet(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'One-time purchase  ·  Lifetime access  ·  Instant delivery',
              style: AppTextStyles.captionRegular(context).copyWith(
                color: Theme.of(context).colorScheme.onSecondary,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
