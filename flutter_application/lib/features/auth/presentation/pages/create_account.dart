import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../bloc/register_user/register_user_bloc.dart';
import '../bloc/register_user/register_user_event.dart';
import '../widgets/custom_input_field.dart';

class CreateAccount extends StatelessWidget {
  const CreateAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final isChecked = context.select(
      (RegisterUserBloc bloc) => bloc.state.isTermsAccepted,
    );

    return Column(
      children: [
        CustomInputField(
          hintText: "Full Name",
          errorText: context.select(
            (RegisterUserBloc bloc) => bloc.state.fullNameError,
          ),
          onChanged: (value) {
            context.read<RegisterUserBloc>().add(
              RegisterUserFullNameChanged(fullName: value),
            );
          },
        ),
        const SizedBox(height: 16),
        CustomInputField(
          hintText: "Email Address",
          errorText: context.select(
            (RegisterUserBloc bloc) => bloc.state.emailError,
          ),
          onChanged: (value) {
            context.read<RegisterUserBloc>().add(
              RegisterUserEmailChanged(email: value),
            );
          },
        ),
        const SizedBox(height: 16),
        CustomInputField(
          hintText: "Password",
          isPassword: true,
          errorText: context.select(
            (RegisterUserBloc bloc) => bloc.state.passwordError,
          ),
          onChanged: (value) {
            context.read<RegisterUserBloc>().add(
              RegisterUserPasswordChanged(password: value),
            );
          },
        ),
        const SizedBox(height: 16),
        CustomInputField(
          hintText: "Confirm Password",
          isPassword: true,
          errorText: context.select(
            (RegisterUserBloc bloc) => bloc.state.confirmPasswordError,
          ),
          onChanged: (value) {
            context.read<RegisterUserBloc>().add(
              RegisterUserConfirmPasswordChanged(confirmPassword: value),
            );
          },
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            SizedBox(height: 18, child: _buildCheckbox(context, isChecked)),
            Expanded(
              child: Text(
                'I agree to the Terms of Service and Privacy Policy',
                style: AppTextStyles.captionRegular(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCheckbox(BuildContext context, bool isChecked) {
    return Checkbox(
      value: isChecked,
      onChanged: (bool? newValue) {
        context.read<RegisterUserBloc>().add(
          RegisterUserTermsChanged(isAccepted: newValue ?? false),
        );
      },
      activeColor: Theme.of(context).colorScheme.primary,
      checkColor: Colors.white,
      side: BorderSide(width: 1.5, color: Theme.of(context).dividerColor),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
  }
}
