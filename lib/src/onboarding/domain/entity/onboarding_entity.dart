import 'package:fixit_partner/src/onboarding/domain/entity/address_entity.dart';
import 'package:fixit_partner/src/onboarding/domain/entity/bank_entity.dart';

class OnboardingEntity {
  final String firstName;
  final String lastName;
  final String email;
  final bool isCurrentAndPermanentAddressSame;
  final String dob;
  final String orderNotifyConfiguration;
  final String phoneNumber;
  final Address addressCurrent;
  final Address addressPermnt;
  final BankDetails bank;
  final int experience;
  final String service;

  OnboardingEntity(
      {required this.bank,
      required this.experience,
      required this.service,
      required this.isCurrentAndPermanentAddressSame,
      required this.addressCurrent,
      required this.addressPermnt,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.dob,
      required this.orderNotifyConfiguration,
      required this.phoneNumber});
}
