import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/custom_input_field.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_colors.dart';

class AddNamePage extends StatefulWidget {
  final String person;
  const AddNamePage({super.key, required this.person});

  @override
  State<AddNamePage> createState() => _AddNamePageState();
}

class _AddNamePageState extends State<AddNamePage> {
  final TextEditingController nameController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentValue = context
        .read<ConnectNavigationBloc>()
        .state
        .personA
        .name;
    if (nameController.text != currentValue) {
      nameController.text = currentValue ?? "";
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ConnectNavigationBloc, ConnectNavigationState>(
      listenWhen: (previous, current) =>
          previous.personA.name != current.personA.name,
      listener: (context, state) {
        if (nameController.text != state.personA.name) {
          nameController.text = state.personA.name ?? "";
        }
      },
      child: Column(
        children: [
          Text(
            'Your name helps personalize the compatibility reading and makes the results feel more meaningful to you.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 24),
          CustomInputField(
            hintText: 'Name',
            controller: nameController,
            onChanged: (value) {
              context.read<ConnectNavigationBloc>().add(
                NameEvent(name: nameController.text, person: widget.person),
              );
            },
          ),
        ],
      ),
    );
  }
}
