import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/auth/domain/entity/verify_otp_entity.dart';

abstract class AuthRepository {
  // to send otp
  ResultFuture<Map<String, dynamic>> sendOTP({required String phoneNumber});
  // to verify  otp
  ResultFuture<Map<String, dynamic>> verifyotp({required VerifyOtp verifyOtp});
  // find partner
  ResultFuture<Map<String, dynamic>> findPartner(
      {required String phoneNumber, required String accessToken});
}
