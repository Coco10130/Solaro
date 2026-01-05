import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/ui/custom_input_field.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_application/features/personalization/domain/entity/place_entity.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_colors.dart';

class AddPlaceOfBirthPage extends StatefulWidget {
  final String person;
  const AddPlaceOfBirthPage({super.key, required this.person});

  @override
  State<AddPlaceOfBirthPage> createState() => _AddPlaceOfBirthPageState();
}

class _AddPlaceOfBirthPageState extends State<AddPlaceOfBirthPage> {
  final TextEditingController _searchPlacesController = TextEditingController();
  bool _isUpdatingProgrammatically = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final state = context.read<ConnectNavigationBloc>().state;
    final currentPerson = widget.person == 'personA'
        ? state.entity?.personA
        : state.entity?.personB;
    final currentValue = currentPerson?.place;

    if (_searchPlacesController.text != currentValue) {
      _searchPlacesController.text = currentValue ?? "";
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
      create: (context) => getIt<PlaceBloc>(),
      child: BlocBuilder<PlaceBloc, PlaceState>(
        builder: (context, searchState) {
          Widget content;
          if (searchState.status == PlaceStateStatus.loading) {
            content = const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CircularProgressIndicator()),
            );
          } else if (searchState.status == PlaceStateStatus.success &&
              _searchPlacesController.text.isNotEmpty) {
            content = searchPlaces(context, searchState);
          } else if (searchState.status == PlaceStateStatus.failed) {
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
                  "Your place of birth allows us to calculate precise planetary positions for your reading.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(
                child:
                    BlocConsumer<ConnectNavigationBloc, ConnectNavigationState>(
                      listenWhen: (prev, curr) {
                        // Listen to the correct person's place changes
                        final prevPlace = widget.person == 'personA'
                            ? prev.entity?.personA.place
                            : prev.entity?.personB.place;
                        final currPlace = widget.person == 'personA'
                            ? curr.entity?.personA.place
                            : curr.entity?.personB.place;
                        return prevPlace != currPlace;
                      },
                      listener: (context, state) {
                        // Update controller with the correct person's place
                        final currentPerson = widget.person == 'personA'
                            ? state.entity?.personA
                            : state.entity?.personB;

                        if (_searchPlacesController.text !=
                            currentPerson?.place) {
                          _isUpdatingProgrammatically = true;
                          _searchPlacesController.text =
                              currentPerson?.place ?? "";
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
                              context.read<PlaceBloc>().add(ClearSearchEvent());
                            } else {
                              context.read<PlaceBloc>().add(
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
        },
      ),
    );
  }

  Widget searchPlaces(BuildContext context, PlaceState searchState) {
    return DecoratedSliver(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: AppColors.borderGradient,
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

  Widget searchedPlacesCard(BuildContext context, PlaceEntity place) {
    final fullAddress = '${place.name}, ${place.address}';
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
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
          context.read<ConnectNavigationBloc>().add(
            PlaceOfBirthEvent(
              person: widget.person,
              place: fullAddress,
              longitude: place.longitude,
              latitude: place.latitude,
              timezone: "Asia/Manila",
            ),
          );

          context.read<PlaceBloc>().add(ClearSearchEvent());
        },
      ),
    );
  }
}
