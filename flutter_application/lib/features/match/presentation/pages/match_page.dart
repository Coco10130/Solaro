import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/match/presentation/bloc/image_picker/image_picker_bloc.dart';
import 'package:flutter_application/features/match/presentation/bloc/match_details/match_details_event.dart';
import 'package:flutter_application/features/match/presentation/widgets/partner_details.dart';
import 'package:flutter_application/features/match/presentation/widgets/quick_add.dart';
import 'package:flutter_application/features/match/presentation/widgets/relationship_type.dart';
import 'package:flutter_application/features/match/presentation/widgets/upload_picture.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_state.dart';
import '../../../personalization/presentation/bloc/place/place_state.dart';
import '../bloc/image_picker/image_picker_state.dart';
import '../bloc/match_details/match_details_bloc.dart';
import '../bloc/match_details/match_details_state.dart';
import '../widgets/match_header.dart';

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
                    listener: (context, imagePickerState) {},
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
          SliverToBoxAdapter(child: MatchHeader()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: UploadPicture(
              imagePickerState: imagePickerState,
              currentUserState: currentUserState,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: RelationshipType(matchDetailsState: matchDetailsState),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: PartnerDetails(
              matchDetailsState: matchDetailsState,
              placeState: placeState,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: QuickAdd()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: _buildPrimaryButton(context)),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton(BuildContext context) {
    return PrimaryButton(
      label: 'Calculate Synergy',
      onTap: () {
        context.read<MatchDetailsBloc>().add(ShowDataEvent());
      },
      icon: Icon(PhosphorIconsRegular.sparkle, color: Colors.amber, size: 20),
    );
  }
}
