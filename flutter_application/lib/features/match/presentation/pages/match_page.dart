import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/core/presentation/ui/scroll_animated_item.dart';
import 'package:flutter_application/core/presentation/ui/snackbar.dart';
import 'package:flutter_application/features/match/presentation/bloc/image_picker/image_picker_bloc.dart';
import 'package:flutter_application/features/match/presentation/bloc/match_details/match_details_event.dart';
import 'package:flutter_application/features/match/presentation/widgets/partner_details.dart';
import 'package:flutter_application/features/match/presentation/widgets/quick_add.dart';
import 'package:flutter_application/features/match/presentation/widgets/relationship_type.dart';
import 'package:flutter_application/features/match/presentation/widgets/upload_picture.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_state.dart';
import '../../../personalization/presentation/bloc/place/place_state.dart';
import '../bloc/image_picker/image_picker_state.dart';
import '../bloc/match_details/match_details_bloc.dart';
import '../bloc/match_details/match_details_state.dart';
import '../widgets/match_header.dart';
import '../widgets/match_validator.dart';

class MatchPage extends StatelessWidget {
  const MatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ImagePickerBloc()),
        BlocProvider(create: (context) => MatchDetailsBloc()),
        BlocProvider(create: (context) => getIt<PlaceBloc>()),
      ],
      child: BlocConsumer<PlaceBloc, PlaceState>(
        listener: (context, placeState) {},
        builder: (context, placeState) {
          return BlocConsumer<CurrentUserBloc, CurrentUserState>(
            listener: (context, currentUserState) {},
            builder: (context, currentUserState) {
              return BlocConsumer<MatchDetailsBloc, MatchDetailsState>(
                listener: (context, matchDetailsState) {},
                builder: (context, matchDetailsState) {
                  return BlocConsumer<ImagePickerBloc, ImagePickerState>(
                    listener: (context, imagePickerState) {
                      if (imagePickerState.status ==
                          ImagePickerStateStatus.success) {
                        context.read<MatchDetailsBloc>().add(
                          PictureEvent(picture: imagePickerState.picture!),
                        );
                      }
                    },
                    builder: (context, imagePickerState) {
                      return _buildBody(
                        context,
                        imagePickerState,
                        currentUserState,
                        matchDetailsState,
                        placeState,
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    ImagePickerState imagePickerState,
    CurrentUserState currentUserState,
    MatchDetailsState matchDetailsState,
    PlaceState placeState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'match_header',
              child: MatchHeader(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'match_upload_picture',
              child: UploadPicture(
                imagePickerState: imagePickerState,
                currentUserState: currentUserState,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'match_relationship_type',
              child: RelationshipType(matchDetailsState: matchDetailsState),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'match_partner_details',
              child: PartnerDetails(
                matchDetailsState: matchDetailsState,
                placeState: placeState,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'match_quick_add',
              child: QuickAdd(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'match_primary_button',
              child: _buildPrimaryButton(
                context,
                matchDetailsState,
                imagePickerState,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton(
    BuildContext context,
    MatchDetailsState matchDetailsState,
    ImagePickerState imagePickerState,
  ) {
    final isValid = MatchValidator.isFormValid(
      matchDetailsState,
      imagePickerState,
    );

    return PrimaryButton(
      label: 'Calculate Synergy',
      onTap: isValid
          ? () {
              context.pushReplacement(
                '/match-loading',
                extra: matchDetailsState.matchEntity,
              );
            }
          : () {
              final message = MatchValidator.getValidationMessage(
                matchDetailsState,
                imagePickerState,
              );
              if (message != null) {
                _showValidationError(context, message);
              }
            },
      icon: Icon(PhosphorIconsRegular.sparkle, color: Colors.amber, size: 20),
    );
  }

  void _showValidationError(BuildContext context, String message) {
    snackBar(context, message, type: SnackbarType.error);
  }
}
