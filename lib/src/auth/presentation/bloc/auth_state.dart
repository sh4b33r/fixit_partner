part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {}

class AuthInitial extends AuthState {
  @override
  List<Object?> get props => [];
}

class AuthLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class SendotpFailure extends AuthState {
  @override
  List<Object?> get props => [];
}

class ReSendotpFailure extends AuthState {
  @override
  List<Object?> get props => [];
}

class SendotpSuccess extends AuthState {
  SendotpSuccess();

  @override
  List<Object?> get props => [];
}

class ReSendotpSuccess extends AuthState {
  @override
  List<Object?> get props => [identityHashCode(this)];
}

class OptVerificationSuccess extends AuthState {
  OptVerificationSuccess();

  @override
  List<Object?> get props => [];
}

class OptVerificationFailed extends AuthState {
  OptVerificationFailed();

  @override
  List<Object?> get props => [identityHashCode(this)];
}

class AuthScreenLoading extends AuthState {
  @override
  List<Object?> get props => [];
}

class FindPartnerSuccess extends AuthState {
  final bool alredyPartner;

  FindPartnerSuccess({required this.alredyPartner});
  @override
  List<Object?> get props => [alredyPartner];
}
