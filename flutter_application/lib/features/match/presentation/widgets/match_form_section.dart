import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../personalization/presentation/bloc/place/place_bloc.dart';
import '../../../personalization/presentation/bloc/place/place_event.dart';
import '../../../personalization/presentation/bloc/place/place_state.dart';
import '../../../personalization/presentation/widgets/personalization_text_form_field.dart';
import '../../../personalization/presentation/widgets/searched_places.dart';
import '../bloc/match_details/match_details_bloc.dart';
import '../bloc/match_details/match_details_event.dart';
import '../bloc/match_details/match_details_state.dart';

class MatchFormSection extends StatefulWidget {
  final MatchDetailsState matchDetailsState;
  final PlaceState placeState;

  const MatchFormSection({
    super.key,
    required this.matchDetailsState,
    required this.placeState,
  });

  @override
  State<MatchFormSection> createState() => _MatchFormSectionState();
}

class _MatchFormSectionState extends State<MatchFormSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FadeInLeft(
          delay: Duration(milliseconds: 100),
          child: PersonalizationTextFormField(
            suffixIcon: PhosphorIconsRegular.user,
            prefixIcon: PhosphorIconsRegular.userCircle,
            hintText: "Partner's Name",
            type: PersonalizationTextFormFieldType.text,
            value: widget.matchDetailsState.matchEntity?.personB.name ?? "",
            onChanged: (value) {
              context.read<MatchDetailsBloc>().add(NameEvent(name: value));
            },
          ),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: Duration(milliseconds: 200),
          child: PersonalizationTextFormField(
            prefixIcon: PhosphorIconsRegular.calendar,
            suffixIcon: PhosphorIconsRegular.calendarBlank,
            hintText: "Partner's Birth Date",
            type: PersonalizationTextFormFieldType.date,
            value:
                widget.matchDetailsState.matchEntity?.personB.birthDate ?? "",
            onChanged: (value) {
              context.read<MatchDetailsBloc>().add(
                BirthDateEvent(birthDate: value),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: Duration(milliseconds: 400),
          child: PersonalizationTextFormField(
            prefixIcon: PhosphorIconsRegular.clock,
            suffixIcon: PhosphorIconsRegular.clock,
            hintText: "Partner's Birth Time",
            type: PersonalizationTextFormFieldType.time,
            value:
                widget.matchDetailsState.matchEntity?.personB.birthTime ?? "",
            onChanged: (value) {
              context.read<MatchDetailsBloc>().add(
                BirthTimeEvent(birthTime: value),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        FadeInLeft(
          delay: Duration(milliseconds: 500),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Text(
              "Exact birth time can provide more accurate compatibility insights, but it's optional. If unknown, we'll use a default time for calculations.",
              style: AppTextStyles.captionRegular(context).copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSecondary.withValues(alpha: 0.5),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: Duration(milliseconds: 600),
          child: _buildPlaceOfBirthSection(
            context,
            widget.matchDetailsState,
            widget.placeState,
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceOfBirthSection(
    BuildContext context,
    MatchDetailsState state,
    PlaceState placeState,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PersonalizationTextFormField(
          prefixIcon: PhosphorIconsRegular.mapPin,
          suffixIcon: PhosphorIconsRegular.mapPin,
          hintText: "Partner's Birth Place",
          type: PersonalizationTextFormFieldType.text,
          value: widget.matchDetailsState.matchEntity?.personB.birthPlace ?? "",
          onChanged: (value) {
            context.read<PlaceBloc>().add(SearchEvent(query: value));
          },
        ),

        // Show results below
        if (placeState.placesEntity != null &&
            placeState.placesEntity!.isNotEmpty &&
            placeState.status != PlaceStateStatus.loading)
          SearchedPlaces(
            placeState: placeState,
            onPlaceTap: (place) {
              context.read<MatchDetailsBloc>().add(
                BirthPlaceEvent(
                  birthPlace: place.name,
                  lat: place.latitude,
                  lon: place.longitude,
                ),
              );

              context.read<PlaceBloc>().add(ClearSearchEvent());
              FocusScope.of(context).unfocus();
            },
          ),

        // Show loading indicator
        if (placeState.status == PlaceStateStatus.loading)
          _buildLoadingIndicator(),
      ],
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Searching...',
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
