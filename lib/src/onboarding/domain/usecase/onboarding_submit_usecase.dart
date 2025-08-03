import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/onboarding/domain/entity/onboarding_entity.dart';
import 'package:fixit_partner/src/onboarding/domain/repository/onboarding_repository.dart';

class OnboardingDataSubmitUsecase {
  OnboardingDataSubmitUsecase({required this.onBoardingRepository});
  final OnboardingRepository onBoardingRepository;
  ResultFuture<Map<String, dynamic>> call(
      {required OnboardingEntity pdata}) async {
    return onBoardingRepository.submitOnboardingData(partnerdata : pdata);
  }
}
