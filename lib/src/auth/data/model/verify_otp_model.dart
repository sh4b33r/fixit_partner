import 'package:fixit_partner/src/auth/domain/entity/verify_otp_entity.dart';

class VerifyOtpModel extends VerifyOtp {
  VerifyOtpModel({
    required super.otp,
    required super.requestId,
    required super.role,
  });

  Map<String, dynamic> toJson() {
    return {
      'otp': otp,
      'requestId': requestId,
      'role': role,
    };
  }

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    return VerifyOtpModel(
      otp: json['otp'],
      requestId: json['requestId'],
      role: json['role'],
    );
  }
}
