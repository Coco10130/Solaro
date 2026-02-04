import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:animate_do/animate_do.dart';

import '../../domain/entity/ascendant_response_entity.dart';
import '../widgets/ascendant_card.dart';
import '../widgets/house_card.dart';

class AllHousesPage extends StatelessWidget {
  final AscendantResponseEntity? item;

  const AllHousesPage({super.key, this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildAppBar(context),
            const SliverToBoxAdapter(child: SizedBox(height: 8)),
            _buildAscendantCard(),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            _buildHouseList(),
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
      backgroundColor: AppColors.background,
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
                  'All Houses',
                  style: AppTextStyles.subHeadingSemiBold,
                ),
              ),
            ),
            Expanded(flex: 1, child: Container()),
          ],
        ),
      ),
    );
  }

  Widget _buildAscendantCard() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverToBoxAdapter(
        child: BounceInDown(
          delay: const Duration(milliseconds: 200),
          child: AscendantCard(
            label: item?.ascendant.label ?? 'Loading ...',
            sign: item?.ascendant.sign ?? 'Loading...',
            dms: item?.ascendant.dms ?? 'Loading...',
          ),
        ),
      ),
    );
  }

  Widget _buildHouseList() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final house = item?.houses[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: FadeInUp(
              delay: Duration(milliseconds: 100 * index),
              child: HouseCard(
                roman: house?.roman ?? 'Loading...',
                dms: house?.dms ?? 'Loading...',
                sign: house?.sign ?? 'Loading...',
              ),
            ),
          );
        }, childCount: item?.houses.length ?? 0),
      ),
    );
  }
}
