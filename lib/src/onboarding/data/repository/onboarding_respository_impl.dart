import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/onboarding/data/data_sources/onboarding_remote_datasource.dart';
import 'package:fixit_partner/src/onboarding/domain/entity/onboarding_entity.dart';
import 'package:fixit_partner/src/onboarding/domain/repository/onboarding_repository.dart';

class OnboardingRespositoryImpl  implements OnboardingRepository{

   final OnboardingRemoteDatasource onboardingRemoteDatasource;
  OnboardingRespositoryImpl({required this.onboardingRemoteDatasource});

  
  @override
  ResultFuture<Map<String, dynamic>> submitOnboardingData({required OnboardingEntity partnerdata}) async {
   return onboardingRemoteDatasource.submitOnboardingData(partnerData: partnerdata);
  }
  
  

}