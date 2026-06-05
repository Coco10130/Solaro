import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../core/presentation/ui/primary_button.dart';
import '../../../../core/presentation/ui/scroll_animated_item.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../personalization/presentation/bloc/place/place_bloc.dart';
import '../bloc/image_picker/image_picker_bloc.dart';
import '../bloc/image_picker/image_picker_state.dart';
import '../bloc/match_details/match_details_bloc.dart';
import '../bloc/match_details/match_details_event.dart';
import '../bloc/match_details/match_details_state.dart';
import '../widgets/match_header.dart';
import '../widgets/match_validator.dart';
import '../widgets/partner_details.dart';
import '../widgets/quick_add.dart';
import '../widgets/relationship_type.dart';
import '../widgets/upload_picture.dart';

class MatchPage extends StatelessWidget {
  const MatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ImagePickerBloc()),
        BlocProvider(create: (_) => MatchDetailsBloc()),
        BlocProvider(create: (_) => getIt<PlaceBloc>()),
      ],
      child: BlocListener<ImagePickerBloc, ImagePickerState>(
        listener: (context, state) {
          if (state.status == ImagePickerStateStatus.success) {
            context.read<MatchDetailsBloc>().add(
              PictureEvent(picture: state.picture!),
            );
          }
        },
        child: _MatchView(),
      ),
    );
  }
}

class _MatchView extends StatelessWidget {
  const _MatchView();

  @override
  Widget build(BuildContext context) {
    final imagePickerState = context.watch<ImagePickerBloc>().state;
    final currentUserState = context.watch<CurrentUserBloc>().state;
    final matchDetailsState = context.watch<MatchDetailsBloc>().state;
    final placeState = context.watch<PlaceBloc>().state;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        clipBehavior: Clip.none,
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
      icon: Icon(PhosphorIcons.sparkleFill, color: Colors.amber, size: 20),
      onTap: () {
        if (isValid) {
          context.push('/match-loading', extra: matchDetailsState.matchEntity);
        } else {
          final message = MatchValidator.getValidationMessage(
            matchDetailsState,
            imagePickerState,
          );
          if (message != null) {
            snackBar(context, message, type: SnackbarType.error);
          }
        }
      },
    );
  }
}
