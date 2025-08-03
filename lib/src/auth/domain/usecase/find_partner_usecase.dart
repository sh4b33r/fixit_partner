import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/auth/domain/repository/auth_repository.dart';

class FindPartnerUsecase {
  final AuthRepository authRepository;

  FindPartnerUsecase({required this.authRepository});

  ResultFuture<Map<String, dynamic>> call(
      {required String phoneNumber, required String accessToken}) async {
    return authRepository.findPartner(
        phoneNumber: phoneNumber, accessToken: accessToken);
  }
}
