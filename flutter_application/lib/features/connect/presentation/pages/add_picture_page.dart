import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_colors.dart';
import '../widgets/circle_container.dart';

class AddPicturePage extends StatelessWidget {
  final String person;
  const AddPicturePage({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ImagePickerBloc, ImagePickerState>(
      listener: (context, state) {
        if (state.status == ImagePickerStateStatus.success) {
          final picked = person == "personA"
              ? state.personAPicture
              : state.personBPicture;
          context.read<ConnectNavigationBloc>().add(
            PictureEvent(picture: picked, person: person),
          );
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            Text(
              'Upload a clear photo to help improve the accuracy of your compatibility reading.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            Expanded(child: _addPicture(context, state)),
            const SizedBox(height: 24),
            (state.personAPicture != null || state.personBPicture != null)
                ? _picture(context, state)
                : SizedBox.shrink(),
          ],
        );
      },
    );
  }

  Widget _addPicture(BuildContext context, ImagePickerState state) {
    return Center(
      child: CircleContainer(
        icon: Icons.add_photo_alternate_outlined,
        imagePickerState: state,
        person: person,
        onTap: () {
          context.read<ImagePickerBloc>().add(
            OpenImagePickerEvent(person: person),
          );
        },
      ),
    );
  }

  Widget _picture(BuildContext context, ImagePickerState state) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        dashPattern: [6, 3],
        radius: Radius.circular(12),
        color: AppColors.card,
        strokeWidth: 2,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  state.personAPicture ?? state.personBPicture ?? '',
                  style: AppTextStyles.bodyMedium,
                ),
              ),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: () {
                context.read<ImagePickerBloc>().add(
                  RemoveImageEvent(person: person),
                );
                context.read<ConnectNavigationBloc>().add(
                  PictureEvent(picture: '', person: person),
                );
              },
              child: Icon(Icons.close, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
