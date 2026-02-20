import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/ascendant_response_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/ascendant_card.dart';
import 'package:flutter_application/features/report/presentation/widgets/house_card.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../../config/theme/app_text_styles.dart';

class AscendantAndHouses extends StatelessWidget {
  final AscendantResponseEntity? item;

  const AscendantAndHouses({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        AscendantCard(
          label: item?.ascendant.label ?? 'Loading ...',
          sign: item?.ascendant.sign ?? 'Loading...',
          dms: item?.ascendant.dms ?? 'Loading...',
        ),
        const SizedBox(height: 16),
        _buildHouses(),
        const SizedBox(height: 16),
        _buildViewAllHousesButton(context),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FadeInLeft(
        delay: const Duration(milliseconds: 100),
        child: Text(
          'Ascendant & Houses',
          style: AppTextStyles.headingSemiBold(
            context,
          ).copyWith(fontStyle: FontStyle.italic),
        ),
      ),
    );
  }

  Widget _buildHouses() {
    return MasonryGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      itemBuilder: (context, index) {
        final house = item?.houses[index];
        return HouseCard(
          roman: house?.roman ?? 'Loading...',
          dms: house?.dms ?? 'Loading...',
          sign: house?.sign ?? 'Loading...',
        );
      },
    );
  }

  Widget _buildViewAllHousesButton(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push('/all-house', extra: item);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Center(
          child: Text(
            "View All 12 Houses",
            style: AppTextStyles.bodySemiBold(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
        ),
      ),
    );
  }
}
