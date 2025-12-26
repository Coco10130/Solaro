import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/core/ui/custom_input_field.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/places_entity.dart';

class PlaceOfBirthPage extends StatefulWidget {
  const PlaceOfBirthPage({super.key});

  @override
  State<PlaceOfBirthPage> createState() => _PlaceOfBirthPageState();
}

class _PlaceOfBirthPageState extends State<PlaceOfBirthPage> {
  late final TextEditingController _searchPlacesController;
  bool _isUpdatingProgrammatically = false;

  @override
  void initState() {
    super.initState();
    _searchPlacesController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentValue = context.read<PersonalizationBloc>().state.placeOfBirth;

    if (_searchPlacesController.text != currentValue) {
      _searchPlacesController.text = currentValue;
    }
  }

  @override
  void dispose() {
    _searchPlacesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SearchPlacesBloc>(),
      child: BlocBuilder<SearchPlacesBloc, SearchPlacesState>(
        builder: (context, searchState) {
          return body(context, searchState);
        },
      ),
    );
  }

  Widget body(BuildContext context, SearchPlacesState searchState) {
    Widget content;

    if (searchState.status == SearchPlacesStateStatus.loading) {
      content = const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: CircularProgressIndicator()),
      );
    } else if (searchState.status == SearchPlacesStateStatus.success &&
        _searchPlacesController.text.isNotEmpty) {
      content = searchPlaces(context, searchState);
    } else if (searchState.status == SearchPlacesStateStatus.failed) {
      log('SEARCH: ${searchState.errorMessage}');
      content = SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Text(
            searchState.errorMessage ?? 'Something went wrong',
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      );
    } else {
      content = const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: Text(
            "We will evaluate the position of stars and planets in your birthplace at the time you were born.",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: BlocConsumer<PersonalizationBloc, PersonalizationState>(
            listenWhen: (prev, curr) => prev.placeOfBirth != curr.placeOfBirth,
            listener: (context, state) {
              if (_searchPlacesController.text != state.placeOfBirth) {
                _isUpdatingProgrammatically = true; // Set flag
                _searchPlacesController.text = state.placeOfBirth;
                _isUpdatingProgrammatically = false;
              }
            },
            builder: (context, personalizationState) {
              return CustomInputField(
                controller: _searchPlacesController,
                hintText: 'Birth place',
                onChanged: (value) {
                  if (_isUpdatingProgrammatically) return;
                  if (value.isEmpty) {
                    context.read<SearchPlacesBloc>().add(ClearSearchEvent());
                  } else {
                    context.read<SearchPlacesBloc>().add(
                      SearchEvent(query: value),
                    );
                  }
                },
              );
            },
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
        content,
        const SliverToBoxAdapter(child: SizedBox(height: 8)),
      ],
    );
  }

  Widget searchPlaces(BuildContext context, SearchPlacesState searchState) {
    return DecoratedSliver(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: AppGradients.border,
      ),
      sliver: SliverPadding(
        padding: const EdgeInsets.all(.5),
        sliver: DecoratedSliver(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(24),
          ),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final place = searchState.placesEntity![index];
              return searchedPlacesCard(context, place);
            }, childCount: searchState.placesEntity!.length),
          ),
        ),
      ),
    );
  }

  Widget searchedPlacesCard(BuildContext context, PlacesEntity place) {
    final fullAddress = '${place.name}, ${place.address}';

    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.surface, width: 1)),
      ),
      child: ListTile(
        title: Text(
          place.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Text(place.address),
        onTap: () {
          context.read<PersonalizationBloc>().add(
            PlaceOfBirthEvent(
              placeOfBirth: fullAddress,
              longitude: place.longitude,
              latitude: place.latitude,
              timezone: place.timezone,
            ),
          );

          context.read<SearchPlacesBloc>().add(ClearSearchEvent());
        },
      ),
    );
  }
}
