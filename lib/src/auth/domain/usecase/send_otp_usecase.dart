import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/auth/domain/repository/auth_repository.dart';

class SendOtpUsecase {
  SendOtpUsecase({required this.authRepository});
  final AuthRepository authRepository;
  ResultFuture<Map<String, dynamic>> call({required String phoneNumber}) async {
    return authRepository.sendOTP(phoneNumber: phoneNumber);
  }
}
