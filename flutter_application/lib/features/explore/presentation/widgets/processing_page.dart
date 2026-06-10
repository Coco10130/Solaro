import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../core/presentation/ui/loading/custom_loading_page.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../../../../core/presentation/ui/success_sheet.dart';
import '../bloc/checkout_session/checkout_session_bloc.dart';
import '../bloc/checkout_session/checkout_session_event.dart';
import '../bloc/checkout_session/checkout_session_state.dart';

class ProcessingPage extends StatelessWidget {
  const ProcessingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<CheckoutSessionBloc>()..add(PostCheckoutSessionEvent()),
      child: BlocConsumer<CheckoutSessionBloc, CheckoutSessionState>(
        listener: _checkoutSessionListener,
        builder: (context, state) {
          return Scaffold(
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: CustomLoadingPage(
                label: 'Reading the stars',
                subLabel: 'Aligning your celestial chart',
              ),
            ),
          );
        },
      ),
    );
  }

  void _checkoutSessionListener(
    BuildContext context,
    CheckoutSessionState state,
  ) async {
    if (state.status == CheckoutSessionStateStatus.failure) {
      context.pop();
      snackBar(context, "${state.errorMessage}", type: SnackbarType.error);
    } else if (state.status == CheckoutSessionStateStatus.success) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      try {
        await Stripe.instance.initPaymentSheet(
          paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: state.clientSecret!,
            merchantDisplayName: 'Solaro',
            style: isDark ? ThemeMode.dark : ThemeMode.light,
            appearance: PaymentSheetAppearance(
              colors: PaymentSheetAppearanceColors(
                primary: Theme.of(context).colorScheme.primary,
                background: Theme.of(context).cardColor,
                componentBackground: Theme.of(context).colorScheme.surface,
                componentBorder: Theme.of(context).dividerColor,
                componentText: Theme.of(context).colorScheme.onPrimary,
                primaryText: Theme.of(context).colorScheme.onPrimary,
                secondaryText: Theme.of(context).colorScheme.onSecondary,
              ),
              shapes: PaymentSheetShape(
                borderRadius: 12,
                shadow: PaymentSheetShadowParams(),
              ),
            ),
          ),
        );
        await Stripe.instance.presentPaymentSheet();
        if (context.mounted) {
          showModalBottomSheet(
            context: context,
            useRootNavigator: true,
            isScrollControlled: true,
            isDismissible: false,
            enableDrag: false,
            backgroundColor: Colors.transparent,
            barrierColor: Colors.black.withValues(alpha: 0.5),
            builder: (context) {
              return BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: const SuccessSheet(
                  label: "Purchase Successful",
                  subLabel:
                      "Your 2026 Year Ahead Report has been unlocked and is now available in your account.",
                ),
              );
            },
          );
        }
      } on StripeException catch (e) {
        if (!context.mounted) return;
        context.pop();
        snackBar(
          context,
          "Payment failed: ${e.error.localizedMessage}",
          type: SnackbarType.error,
        );
      } catch (e) {
        if (!context.mounted) return;
        context.pop();
        snackBar(
          context,
          "An unexpected error occurred: $e",
          type: SnackbarType.error,
        );
      }
    }
  }
}
