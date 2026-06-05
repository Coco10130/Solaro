import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/auth/domain/entity/verify_otp_entity.dart';
import 'package:flutter_application/features/auth/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/verify_otp/verify_otp_event.dart';
import 'package:flutter_application/features/auth/presentation/widgets/success_modal.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/back_header.dart';
import '../../../../core/presentation/ui/loading/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/register_user/register_user_bloc.dart';
import '../bloc/register_user/register_user_event.dart';
import '../bloc/verify_otp/verify_otp_state.dart';

class EmailOtpPage extends StatefulWidget {
  final String hash;
  final String email;

  const EmailOtpPage({super.key, required this.hash, required this.email});

  @override
  State<EmailOtpPage> createState() => _EmailOtpPageState();
}

class _EmailOtpPageState extends State<EmailOtpPage> {
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  final List<TextEditingController> _controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  String? otp;

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<VerifyOtpBloc>(),
      child: BlocConsumer<VerifyOtpBloc, VerifyOtpState>(
        listener: _verifyListener,
        builder: (context, state) {
          return Scaffold(
            body: Stack(
              children: [
                _buildSafeArea(context),
                if (state.status == VerifyOtpStateStatus.loading)
                  Positioned(
                    top: 0,
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      alignment: Alignment.center,
                      color: Colors.black.withValues(alpha: 0.5),
                      child: const CustomLoadingIndicator(),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _verifyListener(BuildContext context, VerifyOtpState state) {
    switch (state.status) {
      case VerifyOtpStateStatus.success:
        context.read<RegisterUserBloc>().add(RegisterUser());
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          barrierColor: Colors.black.withValues(alpha: 0.5),
          builder: (context) {
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
              child: const SuccessModal(),
            );
          },
        );
        break;
      case VerifyOtpStateStatus.failure:
        snackBar(
          context,
          state.errorMessage ?? 'Error',
          type: SnackbarType.error,
        );
        break;
      default:
        break;
    }
  }

  Widget _buildSafeArea(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            BackHeader(title: ""),
            const SizedBox(height: 32),
            Container(
              height: 250,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: isDark
                      ? Assets.images.otpDarkMode.provider()
                      : Assets.images.otpLightMode.provider(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Enter OTP',
              textAlign: TextAlign.center,
              style: AppTextStyles.headingSemiBold(
                context,
              ).copyWith(fontSize: 24),
            ),
            const SizedBox(height: 12),
            Text(
              "We have sent you OTP to your email \n address for verification",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return Padding(
                  padding: EdgeInsets.only(right: index != 3 ? 12 : 0),
                  child: _otpContainer(context, index),
                );
              }),
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: "NEXT",
              onTap: () {
                context.read<VerifyOtpBloc>().add(
                  VerifyOtp(
                    entity: VerifyOtpEntity(
                      email: widget.email,
                      otp: otp,
                      hash: widget.hash,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            const Spacer(),
            Text(
              "Didn't receive the OTP?",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
            const SizedBox(height: 4),
            Text(
              "Resend Code",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.primary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otpContainer(BuildContext context, int index) {
    final isLast = index == 3;

    return SizedBox(
      height: 48,
      width: 48,
      child: TextFormField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly,
        ],
        decoration: InputDecoration(
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Theme.of(context).dividerColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        onChanged: (value) {
          otp = _controllers.map((c) => c.text).join();
          if (value.length == 1) {
            if (isLast) {
              _focusNodes[index].unfocus();
            } else {
              FocusScope.of(context).nextFocus();
            }
          }
        },
      ),
    );
  }
}
