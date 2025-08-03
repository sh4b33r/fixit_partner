import 'package:fixit_partner/src/auth/domain/entity/verify_otp_entity.dart';

import '../../../../core/utils/typedef.dart';
import '../repository/auth_repository.dart';

class VerifyOtpUsecase {
 
 VerifyOtpUsecase({required this.authRepository});

 final AuthRepository authRepository;

 ResultFuture<Map<String,dynamic>> call({required VerifyOtp verifyOtp}){
 return authRepository.verifyotp(verifyOtp: verifyOtp);

 }
}