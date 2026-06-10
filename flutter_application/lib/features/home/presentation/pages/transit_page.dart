import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/transit_entity.dart';
import '../widgets/transit_banner_card.dart';
import '../widgets/transit_banner_card_sheet.dart';

class TransitPage extends StatelessWidget {
  final List<TransitEntity>? transit;

  const TransitPage({super.key, required this.transit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(slivers: [_appBar(context), _body(context)]),
      ),
    );
  }

  Widget _appBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      leadingWidth: double.infinity,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      leading: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: Icon(
              Theme.of(context).platform == TargetPlatform.iOS
                  ? PhosphorIconsBold.caretLeft
                  : PhosphorIconsBold.arrowLeft,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Transit Insights',
            style: AppTextStyles.headingSemiBold(context),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    return Text(title, style: AppTextStyles.headingMedium(context));
  }

  Widget _body(BuildContext context) {
    final groupedTransits = <String, List<TransitEntity>>{};

    for (final item in transit ?? []) {
      groupedTransits.putIfAbsent(item.timing.label, () => []).add(item);
    }
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          ...groupedTransits.entries.expand(
            (group) => [
              _sectionHeader(context, group.key),
              const SizedBox(height: 16),

              ...List.generate(
                group.value.length,
                (index) => Padding(
                  padding: EdgeInsets.only(
                    bottom: index == group.value.length - 1 ? 0 : 16,
                  ),
                  child: _buildTransitCard(context, group.value[index]),
                ),
              ),
            ],
          ),
        ]),
      ),
    );
  }

  Widget _buildTransitCard(BuildContext context, TransitEntity transit) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          barrierColor: Colors.black.withValues(alpha: 0.6),
          builder: (context) => BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
            child: TransitBannerCardSheet(transit: transit),
          ),
        );
      },
      child: TransitBannerCard(transit: transit, isWidthFull: true),
    );
  }
}
