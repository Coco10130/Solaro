import 'dart:io';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/auth/presentation/bloc/current_user/current_user_state.dart';
import 'package:flutter_application/features/match/presentation/bloc/image_picker/image_picker_bloc.dart';
import 'package:flutter_application/features/match/presentation/bloc/image_picker/image_picker_event.dart';
import 'package:flutter_application/features/match/presentation/bloc/image_picker/image_picker_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class UploadPicture extends StatelessWidget {
  final ImagePickerState imagePickerState;
  final CurrentUserState currentUserState;

  const UploadPicture({
    super.key,
    required this.imagePickerState,
    required this.currentUserState,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FadeInLeft(
          delay: const Duration(milliseconds: 100),
          child: _buildAddPicture(
            context,
            currentUserState.userEntity?.userImage ?? "",
            true,
          ),
        ),
        const SizedBox(width: 24),
        FadeIn(
          delay: const Duration(milliseconds: 100),
          child: Icon(
            PhosphorIcons.plus(PhosphorIconsStyle.regular),
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
        const SizedBox(width: 24),
        GestureDetector(
          onTap: () {
            context.read<ImagePickerBloc>().add(
              OpenImagePickerEvent(picture: imagePickerState.picture ?? ""),
            );
          },
          child: FadeInRight(
            delay: const Duration(milliseconds: 100),
            child: _buildAddPicture(context, imagePickerState.picture, false),
          ),
        ),
      ],
    );
  }

  Widget _buildAddPicture(
    BuildContext context,
    String? picture,
    bool showName,
  ) {
    final hasImage = picture != null && picture.isNotEmpty;
    final isNetworkImage = hasImage && picture.startsWith('http');

    return Column(
      children: [
        _buildPicturePlaceholder(
          context,
          hasImage,
          isNetworkImage,
          picture ?? "",
        ),
        const SizedBox(height: 16),
        Text(
          showName
              ? currentUserState.userEntity?.userName ?? "Name"
              : "Partner",
          style: AppTextStyles.bodySemiBold(context).copyWith(
            color: showName
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.onSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildPicturePlaceholder(
    BuildContext context,
    bool hasImage,
    bool isNetworkImage,
    String picture,
  ) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          shape: BoxShape.circle,
        ),
        child: ClipOval(
          child: hasImage
              ? isNetworkImage
                    ? Image.network(
                        picture,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => _cameraIcon(context),
                      )
                    : Image.file(File(picture), fit: BoxFit.cover)
              : _cameraIcon(context),
        ),
      ),
    );
  }

  Widget _cameraIcon(BuildContext context) {
    return Center(
      child: Icon(
        PhosphorIconsRegular.camera,
        color: Theme.of(context).colorScheme.onSecondary,
      ),
    );
  }
}
