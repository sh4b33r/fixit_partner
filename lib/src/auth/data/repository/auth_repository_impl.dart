import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:fixit_partner/src/auth/domain/entity/verify_otp_entity.dart';
import 'package:fixit_partner/src/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  AuthRepositoryImpl({required this.authRemoteDataSource});
  @override
  ResultFuture<Map<String, dynamic>> sendOTP(
      {required String phoneNumber}) async {
    return authRemoteDataSource.sendOtp(phoneNumber: phoneNumber);
  }

  @override
  ResultFuture<Map<String, dynamic>> verifyotp(
      {required VerifyOtp verifyOtp}) async {
    return authRemoteDataSource.verifyotp(verifyOtp: verifyOtp);
  }

  @override
  ResultFuture<Map<String, dynamic>> findPartner(
      {required String phoneNumber, required String accessToken}) async {
    return authRemoteDataSource.findPartner(
        phoneNumber: phoneNumber, accessToken: accessToken);
  }
}
