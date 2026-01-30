import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_colors.dart';
import '../../domain/entity/place_entity.dart';
import '../bloc/personalization/personalization_bloc.dart';
import '../bloc/personalization/personalization_event.dart';
import '../bloc/place/place_bloc.dart';
import '../bloc/place/place_event.dart';
import '../bloc/place/place_state.dart';
import 'places_card.dart';

class SearchedPlaces extends StatelessWidget {
  final PlaceState placeState;

  const SearchedPlaces({super.key, required this.placeState});

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          color: AppColors.secondaryBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        constraints: const BoxConstraints(maxHeight: 300),
        child: ListView.separated(
          shrinkWrap: true,
          padding: const EdgeInsets.all(8),
          itemCount: placeState.placesEntity!.length,
          separatorBuilder: (context, index) => Divider(
            color: AppColors.textTertiary.withValues(alpha: 0.1),
            height: 1,
          ),
          itemBuilder: (context, index) {
            final place = placeState.placesEntity![index];
            return _buildPlaceItem(context, place);
          },
        ),
      ),
    );
  }

  Widget _buildPlaceItem(BuildContext context, PlaceEntity place) {
    return InkWell(
      onTap: () {
        context.read<PersonalizationBloc>().add(
          UpdatePlaceOfBirthEvent(
            placeOfBirth: place.name,
            lat: place.latitude,
            lon: place.longitude,
          ),
        );
        context.read<PlaceBloc>().add(ClearSearchEvent());
        FocusScope.of(context).unfocus();
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: PlacesCard(place: place),
      ),
    );
  }
}
