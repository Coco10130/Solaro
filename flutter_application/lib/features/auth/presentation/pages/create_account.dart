import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../widgets/custom_input_field.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomInputField(hintText: "Full Name"),
        const SizedBox(height: 16),
        CustomInputField(hintText: "Email Address"),
        const SizedBox(height: 16),
        CustomInputField(hintText: "Password", isPassword: true),
        const SizedBox(height: 16),
        CustomInputField(hintText: "Confirm Password", isPassword: true),
        const SizedBox(height: 12),
        Row(
          children: [
            SizedBox(
              height: 18,
              child: Checkbox(
                value: isChecked,
                onChanged: (bool? newValue) {
                  setState(() {
                    isChecked = newValue ?? false;
                  });
                },
                activeColor: AppColors.primaryDefault,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
            ),
            Expanded(
              child: Text(
                'I agree to the Terms of Service and Privacy Policy',
                style: AppTextStyles.captionRegular,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
