import 'package:flutter/material.dart';

import '../../domain/entity/place_entity.dart';
import '../bloc/place/place_state.dart';
import 'places_card.dart';

class SearchedPlaces extends StatelessWidget {
  final PlaceState placeState;
  final void Function(PlaceEntity place) onPlaceTap;

  const SearchedPlaces({
    super.key,
    required this.placeState,
    required this.onPlaceTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        constraints: const BoxConstraints(maxHeight: 300),
        child: ListView.separated(
          shrinkWrap: true,
          padding: const EdgeInsets.all(8),
          itemCount: placeState.placesEntity!.length,
          separatorBuilder: (context, index) => Divider(
            color: Theme.of(context).colorScheme.onTertiary.withValues(alpha: 0.1),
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
      onTap: () => onPlaceTap(place),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: PlacesCard(place: place),
      ),
    );
  }
}
