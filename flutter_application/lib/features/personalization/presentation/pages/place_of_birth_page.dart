import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/core/ui/custom_input_field.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/retrievePlaces/retrieve_places_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/retrievePlaces/retrieve_places_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/retrievePlaces/retrieve_places_state.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:uuid/uuid.dart';

class PlaceOfBirthPage extends StatefulWidget {
  const PlaceOfBirthPage({super.key});

  @override
  State<PlaceOfBirthPage> createState() => _PlaceOfBirthPageState();
}

class _PlaceOfBirthPageState extends State<PlaceOfBirthPage> {
  late final TextEditingController _searchPlacesController;
  String get mapboxToken => dotenv.env['MAPBOX_ACCESS_TOKEN'] ?? '';
  String? sessionToken;

  @override
  void initState() {
    super.initState();
    _searchPlacesController = TextEditingController();
    _generateSessionToken();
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

  void _generateSessionToken() {
    sessionToken = const Uuid().v4();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<SearchPlacesBloc>()),
        BlocProvider(create: (context) => getIt<RetrievePlacesBloc>()),
      ],
      child: BlocListener<RetrievePlacesBloc, RetrievePlacesState>(
        listener: (context, retrievePlacesState) {
          if (retrievePlacesState.status == RetrievePlacesStateStatus.success &&
              retrievePlacesState.mapboxPlacesEntity != null) {
            final retrievedPlace = retrievePlacesState.mapboxPlacesEntity!;
            log(
              '${retrievedPlace.longitude}, ${retrievedPlace.latitude}, in Place of birth page',
            );
            context.read<PersonalizationBloc>().add(
              PlaceOfBirthEvent(
                placeOfBirth: _searchPlacesController.text,
                longitude: retrievedPlace.longitude,
                latitude: retrievedPlace.latitude,
              ),
            );
          }
        },
        child: BlocBuilder<SearchPlacesBloc, SearchPlacesState>(
          builder: (context, searchState) {
            return body(context, searchState);
          },
        ),
      ),
    );
  }

  Widget body(BuildContext context, SearchPlacesState searchState) {
    Widget content;
    if (searchState.status == SearchPlacesStateStatus.loading) {
      content = SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: CircularProgressIndicator()),
      );
    } else if (searchState.status == SearchPlacesStateStatus.success &&
        _searchPlacesController.text.isNotEmpty) {
      content = searchPlaces(context, searchState);
    } else if (searchState.status == SearchPlacesStateStatus.failed) {
      content = SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Text(
            '${searchState.errorMessage}',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 20),
          ),
        ),
      );
    } else {
      content = SliverToBoxAdapter(child: SizedBox.shrink());
    }
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Text(
            "We will evaluate the position of stars and planets in your birthplace at the time you were born.",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        SliverToBoxAdapter(child: const SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: BlocConsumer<PersonalizationBloc, PersonalizationState>(
            listenWhen: (previous, current) =>
                previous.placeOfBirth != current.placeOfBirth,
            listener: (context, personalizationState) {
              if (_searchPlacesController.text !=
                  personalizationState.placeOfBirth) {
                _searchPlacesController.text =
                    personalizationState.placeOfBirth;
              }
            },
            builder: (context, personalizationState) {
              return CustomInputField(
                controller: _searchPlacesController,
                hintText: 'Birth place',
                onChanged: (value) {
                  if (value.isEmpty) {
                    context.read<SearchPlacesBloc>().add(ClearSearchEvent());
                    return;
                  } else if (value.isNotEmpty && sessionToken != null) {
                    context.read<SearchPlacesBloc>().add(
                      SearchEvent(
                        query: value,
                        sessionToken: sessionToken!,
                        mapboxToken: mapboxToken,
                        limit: 5,
                      ),
                    );
                  }
                },
              );
            },
          ),
        ),
        SliverToBoxAdapter(child: const SizedBox(height: 16)),
        content,
        SliverToBoxAdapter(child: const SizedBox(height: 8)),
      ],
    );
  }

  Widget searchPlaces(BuildContext context, SearchPlacesState searchState) {
    return DecoratedSliver(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: AppGradients.borderGradient,
      ),
      sliver: SliverPadding(
        padding: const EdgeInsetsGeometry.all(.5),
        sliver: DecoratedSliver(
          decoration: BoxDecoration(
            color: AppColors.container,
            borderRadius: BorderRadius.circular(24),
          ),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final place = searchState.mapboxPlacesEntity![index];
              return searchedPlacesCard(context, place);
            }, childCount: searchState.mapboxPlacesEntity!.length),
          ),
        ),
      ),
    );
  }

  Widget searchedPlacesCard(BuildContext context, MapboxPlacesEntity place) {
    final fullAddress = '${place.name}, ${place.address}';
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black, width: 1)),
      ),
      child: ListTile(
        title: Text(
          place.name,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          place.address,
          style: TextStyle(color: AppColors.textMuted),
        ),
        onTap: () {
          _searchPlacesController.text = fullAddress;
          context.read<RetrievePlacesBloc>().add(
            RetrieveEvent(
              mapboxId: place.id,
              sessionToken: sessionToken!,
              mapboxToken: mapboxToken,
            ),
          );
        },
      ),
    );
  }
}
