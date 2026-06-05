import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_state.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_form.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_text_form_field.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/searched_places.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../bloc/personalization/personalization_bloc.dart';
import '../bloc/personalization/personalization_state.dart';

class FormSection extends StatelessWidget {
  const FormSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PersonalizationBloc, PersonalizationState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Column(
          children: [
            const SizedBox(height: 24),

            PersonalizationForm(
              label: "username",
              hintText: "Username",
              prefixIcon: PhosphorIconsRegular.userCircle,
              suffixIcon: PhosphorIconsRegular.user,
              type: PersonalizationTextFormFieldType.text,
              value: state.username ?? "",
              onChanged: (value) {
                context.read<PersonalizationBloc>().add(
                  UpdateUsernameEvent(username: value),
                );
              },
            ),
            const SizedBox(height: 24),

            PersonalizationForm(
              label: "date of birth",
              hintText: "Date of Birth",
              prefixIcon: PhosphorIconsRegular.calendar,
              suffixIcon: PhosphorIconsRegular.calendarBlank,
              type: PersonalizationTextFormFieldType.date,
              value: state.dateOfBirth ?? "",
              onChanged: (value) {
                context.read<PersonalizationBloc>().add(
                  UpdateDateOfBirthEvent(dateOfBirth: value),
                );
              },
            ),
            const SizedBox(height: 24),

            PersonalizationForm(
              label: "time of birth",
              hintText: "Time of Birth",
              prefixIcon: PhosphorIconsRegular.clock,
              suffixIcon: PhosphorIconsRegular.clock,
              type: PersonalizationTextFormFieldType.time,
              value: state.timeOfBirth ?? "",
              onChanged: (value) {
                context.read<PersonalizationBloc>().add(
                  UpdateTimeOfBirthEvent(timeOfBirth: value),
                );
              },
            ),
            const SizedBox(height: 24),

            _buildPlaceOfBirthSection(context, state),

            const SizedBox(height: 24),

            PersonalizationForm(
              label: "gender",
              hintText: "Gender",
              prefixIcon: PhosphorIconsRegular.genderIntersex,
              suffixIcon: PhosphorIconsRegular.genderIntersex,
              type: PersonalizationTextFormFieldType.gender,
              value: state.gender ?? "",
              onChanged: (value) {
                context.read<PersonalizationBloc>().add(
                  UpdateGenderEvent(gender: value),
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        );
      },
    );
  }

  Widget _buildPlaceOfBirthSection(
    BuildContext context,
    PersonalizationState state,
  ) {
    return BlocBuilder<PlaceBloc, PlaceState>(
      builder: (context, placeState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PersonalizationForm(
              label: "place of birth",
              hintText: "Place of Birth",
              prefixIcon: PhosphorIconsRegular.mapPin,
              suffixIcon: PhosphorIconsRegular.magnifyingGlass,
              type: PersonalizationTextFormFieldType.text,
              value: state.placeOfBirth ?? "",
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
              ),

            // Show loading indicator
            if (placeState.status == PlaceStateStatus.loading)
              _buildLoadingIndicator(context),
          ],
        );
      },
    );
  }

  Widget _buildLoadingIndicator(BuildContext context) {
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
