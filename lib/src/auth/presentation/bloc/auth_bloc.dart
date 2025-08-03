import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:fixit_partner/src/auth/domain/entity/verify_otp_entity.dart';
import 'package:fixit_partner/src/auth/domain/usecase/find_partner_usecase.dart';
import 'package:fixit_partner/src/auth/domain/usecase/send_otp_usecase.dart';
import 'package:fixit_partner/src/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:fixit_partner/src/preference/domain/usecase/set_preference_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SendOtpUsecase sendOtpUsecase;
  final VerifyOtpUsecase verifyOtpUsecase;
  final SetPreferenceUsecase setPreferenceUsecase;
  final FindPartnerUsecase findPartnerUsecase;
  String? requestId;
  String? phoneNumber;

  AuthBloc(
      {required this.verifyOtpUsecase,
      required this.sendOtpUsecase,
      required this.setPreferenceUsecase,
      required this.findPartnerUsecase})
      : super(AuthInitial()) {
    // on sending otp
    on<SendOtpEvent>((event, emit) => _sendOTP(event: event, emit: emit));

    // on verfying otp
    on<VerifyOtpEvent>(
        (event, emit) => _verifyotpEvent(event: event, emit: emit));

    // on resend otp
    on<ResendOtpEvent>(
      (event, emit) => _resendOtp(event: event, emit: emit),
    );

    // on find partner
    on<FindPartnerEvent>(
        (event, emit) => _findPartner(event: event, emit: emit));
  }
  _sendOTP(
      {required SendOtpEvent event, required Emitter<AuthState> emit}) async {
    emit(AuthLoadingState());
    phoneNumber = event.phoneNumber;
    final response = await sendOtpUsecase(phoneNumber: event.phoneNumber);
    response.fold((left) {
      emit(SendotpFailure());
    }, (right) {
      requestId = right['requestId'];
      emit(SendotpSuccess());
    });
  }

  _verifyotpEvent(
      {required VerifyOtpEvent event, required Emitter<AuthState> emit}) async {
    emit(AuthLoadingState());
    final response = await verifyOtpUsecase(
        verifyOtp:
            VerifyOtp(otp: event.otp, requestId: requestId!, role: 'Partner'));
    await response.fold(
      (l) async {
        if (!emit.isDone) {
          emit(OptVerificationFailed());
        }
      },
      (r) async {
        await setPreferenceUsecase(key: 'accessToken', value: r['accessToken']);
        await setPreferenceUsecase(
            key: 'refreshToken', value: r['refreshToken']);
        await setPreferenceUsecase(
            key: 'phoneNumber', value: phoneNumber);
        if (!emit.isDone) {
          emit(OptVerificationSuccess());
        }
        if (!emit.isDone) {
          emit(AuthScreenLoading());
        }
        if (!emit.isDone) {
          add(FindPartnerEvent(accessToken: r['accessToken']));
        }
        // emit(OptVerificationSuccess());
        // emit(AuthScreenLoding());
        // add(FindPartnerEvent(accessToken: r['accessToken']));
      },
    );
  }

  _resendOtp(
      {required ResendOtpEvent event, required Emitter<AuthState> emit}) async {
    if (phoneNumber != null) {
      final response = await sendOtpUsecase(phoneNumber: phoneNumber!);
      response.fold((left) {
        emit(ReSendotpFailure());
      }, (right) {
        requestId = right['requestId'];
        emit(ReSendotpSuccess());
      });
    }
  }

  _findPartner(
      {required FindPartnerEvent event,
      required Emitter<AuthState> emit}) async {
    final res = await findPartnerUsecase(
        accessToken: event.accessToken, phoneNumber: phoneNumber!);
    await res.fold(
      (l) {
        emit(OptVerificationFailed());
      },
      (r) async {
        if (r.isEmpty) {
          await setPreferenceUsecase(key: 'isAlredyPartner', value: false);
          emit(FindPartnerSuccess(alredyPartner: false));
        } else {
          await setPreferenceUsecase(key: 'isAlredyPartner', value: true);
          emit(FindPartnerSuccess(alredyPartner: true));
        }
      },
    );
  }
}
