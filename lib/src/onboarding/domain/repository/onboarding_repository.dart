import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/onboarding/domain/entity/onboarding_entity.dart';

abstract class OnboardingRepository{

ResultFuture<Map<String,dynamic>> submitOnboardingData({required OnboardingEntity partnerdata});



}