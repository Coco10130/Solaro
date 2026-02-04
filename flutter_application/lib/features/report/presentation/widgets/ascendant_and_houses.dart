import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/report/domain/entity/ascendant_response_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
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
        _buildSectionTitle(),
        const SizedBox(height: 16),
        _buildAscendant(),
        const SizedBox(height: 16),
        _buildHouses(),
        const SizedBox(height: 16),
        _buildViewAllHousesButton(),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        'Ascendant & Houses',
        style: AppTextStyles.headingSemiBold.copyWith(
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  Widget _buildAscendant() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryDefault,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ascendant (rising)".toUpperCase(),
                      style: AppTextStyles.captionBold.copyWith(
                        color: Color(0xFFA0A0B8),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item?.ascendant.sign ?? 'Loading...',
                      style: AppTextStyles.headingSemiBold.copyWith(
                        color: Colors.white,
                        fontSize: 32,
                        height: 0.9,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(500),
                  border: Border.all(color: Colors.white24),
                ),
                child: Icon(
                  PhosphorIcons.sparkle(PhosphorIconsStyle.fill),
                  color: AppColors.background,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(height: 1, color: Colors.white10),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                item?.ascendant.label ?? 'Loading ...',
                style: AppTextStyles.captionRegular.copyWith(
                  color: Color(0xFFA0A0B8),
                ),
              ),
              const Spacer(),
              Text(
                item?.ascendant.dms ?? 'Loading...',
                style: AppTextStyles.captionRegular.copyWith(
                  color: Color(0xFFA0A0B8),
                ),
              ),
            ],
          ),
        ],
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
        return _buildHousesCard(house);
      },
    );
  }

  Widget _buildHousesCard(HousesEntity? house) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        color: AppColors.secondaryBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "${house?.roman} House".toUpperCase(),
                style: AppTextStyles.captionBold.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              const Spacer(),
              Text(
                house?.dms ?? 'Loading...',
                style: AppTextStyles.captionBold.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            house?.sign ?? 'Loading...',
            style: AppTextStyles.subHeadingSemiBold,
          ),
        ],
      ),
    );
  }

  Widget _buildViewAllHousesButton() {
    return InkWell(
      onTap: () {
        log('View All 12 Houses tapped');
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Center(
          child: Text(
            "View All 12 Houses",
            style: AppTextStyles.bodySemiBold.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
