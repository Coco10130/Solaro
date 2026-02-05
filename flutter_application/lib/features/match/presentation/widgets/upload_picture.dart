import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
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
        _buildAddPicture(currentUserState.userEntity?.userImage ?? "", true),
        const SizedBox(width: 24),
        Icon(
          PhosphorIcons.plus(PhosphorIconsStyle.regular),
          color: AppColors.textTertiary,
        ),
        const SizedBox(width: 24),
        GestureDetector(
          onTap: () {
            context.read<ImagePickerBloc>().add(
              OpenImagePickerEvent(picture: imagePickerState.picture ?? ""),
            );
          },
          child: _buildAddPicture(imagePickerState.picture, false),
        ),
      ],
    );
  }

  Widget _buildAddPicture(String? picture, bool showName) {
    final hasImage = picture != null && picture.isNotEmpty;
    final isNetworkImage = hasImage && picture.startsWith('http');

    return Column(
      children: [
        _buildPicturePlaceholder(hasImage, isNetworkImage, picture ?? ""),
        const SizedBox(height: 16),
        Text(
          showName
              ? currentUserState.userEntity?.userName ?? "Name"
              : "Partner",
          style: AppTextStyles.bodySemiBold.copyWith(
            color: showName ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildPicturePlaceholder(
    bool hasImage,
    bool isNetworkImage,
    String picture,
  ) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.card,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: AppColors.secondaryBackground,
          shape: BoxShape.circle,
        ),
        child: ClipOval(
          child: hasImage
              ? isNetworkImage
                    ? Image.network(
                        picture,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => _cameraIcon(),
                      )
                    : Image.file(File(picture), fit: BoxFit.cover)
              : _cameraIcon(),
        ),
      ),
    );
  }

  Widget _cameraIcon() {
    return Center(
      child: Icon(PhosphorIconsRegular.camera, color: AppColors.textSecondary),
    );
  }
}
