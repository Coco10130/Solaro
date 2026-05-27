abstract class SendOtpEvent {}

class SendOtp extends SendOtpEvent {
  final String? email;

  SendOtp({required this.email});
}
