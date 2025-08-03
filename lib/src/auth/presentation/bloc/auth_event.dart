part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {}

class SendOtpEvent extends AuthEvent {
  final String phoneNumber;

  SendOtpEvent({required this.phoneNumber});

  @override
  List<Object?> get props => [phoneNumber];
}

class VerifyOtpEvent extends AuthEvent {
  final int otp;

  VerifyOtpEvent({required this.otp});

  @override
  List<Object?> get props => [otp];
}

class ResendOtpEvent extends AuthEvent {
  @override
  List<Object?> get props => [];
}

class FindPartnerEvent extends AuthEvent {
  final String accessToken;

  FindPartnerEvent({required this.accessToken});
  @override
  List<Object?> get props => [accessToken];
}
