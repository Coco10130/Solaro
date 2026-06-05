import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../core/presentation/ui/loading/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/checkout_session/checkout_session_bloc.dart';
import '../bloc/checkout_session/checkout_session_event.dart';
import '../bloc/checkout_session/checkout_session_state.dart';

class CheckoutSheet extends StatelessWidget {
  const CheckoutSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CheckoutSessionBloc>(),
      child: BlocConsumer<CheckoutSessionBloc, CheckoutSessionState>(
        listener: _postCheckoutSessionListener,
        builder: (context, state) {
          return Stack(
            children: [
              _body(context, state),
              if (state.status == CheckoutSessionStateStatus.loading)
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
          );
        },
      ),
    );
  }

  void _postCheckoutSessionListener(
    BuildContext context,
    CheckoutSessionState state,
  ) {
    if (state.status == CheckoutSessionStateStatus.failure) {
      snackBar(context, "${state.errorMessage}");
    } else if (state.status == CheckoutSessionStateStatus.success) {
      context.read<CheckoutSessionBloc>().add(
        InitStripeEvent(clientSecret: state.clientSecret!),
      );
    }
  }

  Widget _body(BuildContext context, CheckoutSessionState state) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.90,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 2, 24, 24),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),

            // Drag Handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).dividerColor,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 24),
            Flexible(
              child: CustomScrollView(
                shrinkWrap: true,
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: primaryColor.withValues(alpha: 0.12),
                          ),
                          child: Icon(
                            PhosphorIcons.sparkleFill,
                            color: primaryColor,
                            size: 32,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "Complete Purchase",
                          style: AppTextStyles.headingBold(context),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Unlock your full year ahead",
                          style: AppTextStyles.bodyRegular(context).copyWith(
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                        ),

                        const SizedBox(height: 16),

                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Theme.of(context).dividerColor,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                PhosphorIconsRegular.sparkle,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "2026 Year Ahead Report",
                                      style: AppTextStyles.bodyBold(context),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "Lifetime access",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "\$29.99",
                                style: AppTextStyles.bodySemiBold(context),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        _benefit(context, "12-month personalized forecast"),
                        _benefit(context, "40+ chart insights"),
                        _benefit(context, "Lucky dates & opportunities"),
                        _benefit(context, "Lifetime access"),

                        const SizedBox(height: 24),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Payment Method",
                            style: AppTextStyles.bodySemiBold(context),
                          ),
                        ),

                        const SizedBox(height: 12),

                        _paymentMethodCard(
                          context,
                          "Apple Pay",
                          Icons.apple,
                          false,
                        ),
                        const SizedBox(height: 6),
                        _paymentMethodCard(
                          context,
                          "G-CASH",
                          Icons.money,
                          true,
                        ),

                        const SizedBox(height: 24),

                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Total",
                                    style: AppTextStyles.captionRegular(
                                      context,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "\$29.99",
                                    style: AppTextStyles.headingBold(context),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: primaryColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  "One-Time Purchase",
                                  style: AppTextStyles.captionBold(
                                    context,
                                  ).copyWith(color: primaryColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: "Continue to Payment",
              onTap: () async {
                // showDialog(
                //   context: context,
                //   builder: (context) {
                //     return ConfirmationDialog();
                //   },
                // );
                context.read<CheckoutSessionBloc>().add(
                  PostCheckoutSessionEvent(),
                );
              },
            ),

            const SizedBox(height: 12),

            Text(
              "Secure payment • Instant access after purchase",
              textAlign: TextAlign.center,
              style: AppTextStyles.captionRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _benefit(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget _paymentMethodCard(
    BuildContext context,
    String paymentMethod,
    IconData icon,
    bool isCheck,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 12),
          Expanded(child: Text(paymentMethod)),
          Icon(
            isCheck ? Icons.check_circle : Icons.check_circle_outline,
            color: Theme.of(context).colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
