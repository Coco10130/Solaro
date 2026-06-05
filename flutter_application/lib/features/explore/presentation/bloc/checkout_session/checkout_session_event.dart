abstract class CheckoutSessionEvent {}

class PostCheckoutSessionEvent extends CheckoutSessionEvent {}

class InitStripeEvent extends CheckoutSessionEvent {
  final String clientSecret;

  InitStripeEvent({required this.clientSecret});
}
