import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/custom_input_field.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsernamePage extends StatefulWidget {
  const UsernamePage({super.key});

  @override
  State<UsernamePage> createState() => _UsernamePageState();
}

class _UsernamePageState extends State<UsernamePage> {
  late final TextEditingController _usernameController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentValue = context.read<PersonalizationBloc>().state.username;
    if (_usernameController.text != currentValue) {
      _usernameController.text = currentValue;
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PersonalizationBloc, PersonalizationState>(
      listenWhen: (previous, current) => previous.username != current.username,
      listener: (context, state) {
        if (_usernameController.text != state.username) {
          _usernameController.text = state.username;
        }
      },
      builder: (context, state) {
        return Container(child: body(context));
      },
    );
  }

  Widget body(BuildContext context) {
    return Column(
      children: [
        Text(
          "A username matters because it holds a personal energy signature that reflects your astrological vibe.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        CustomInputField(
          hintText: 'Username',
          controller: _usernameController,
          onChanged: (value) {
            if (value.isEmpty) {
              return;
            } else {
              context.read<PersonalizationBloc>().add(
                UsernameEvent(username: _usernameController.text),
              );
            }
          },
        ),
      ],
    );
  }
}
