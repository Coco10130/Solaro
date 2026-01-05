import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_state.dart';

import '../../../../config/theme/app_colors.dart';

class CircleContainer extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final ImagePickerState? imagePickerState;
  final ConnectNavigationState? connectNavigationState;
  final String person;

  const CircleContainer({
    super.key,
    this.icon = Icons.person_add,
    this.onTap,
    this.imagePickerState,
    this.connectNavigationState,
    required this.person,
  });

  @override
  State<CircleContainer> createState() => _CircleContainerState();
}

class _CircleContainerState extends State<CircleContainer>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final picture = widget.person == "personA"
        ? widget.imagePickerState?.personAPicture ??
              widget.connectNavigationState?.entity?.personAImage
        : widget.person == "personB"
        ? widget.imagePickerState?.personBPicture ??
              widget.connectNavigationState?.entity?.personBImage
        : null;
    return GestureDetector(
      onTap: widget.onTap,
      child: CardBackground(
        stroke: false,
        radius: 500,
        child: DottedBorder(
          // animation: controller,
          options: RoundedRectDottedBorderOptions(
            dashPattern: [6, 3],
            radius: Radius.circular(500),
            gradient: AppColors.primaryGradient,
          ),
          child: ClipOval(
            child: SizedBox(
              height: 120,
              width: 120,
              child: picture != null
                  ? Image.file(
                      File(picture),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Icon(
                            widget.icon,
                            color: AppColors.textSecondary,
                            size: 32,
                          ),
                        );
                      },
                    )
                  : Center(
                      child: Icon(
                        widget.icon,
                        color: AppColors.textSecondary,
                        size: 32,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
