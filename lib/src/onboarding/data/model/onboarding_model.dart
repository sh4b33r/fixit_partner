import 'package:fixit_partner/src/onboarding/data/model/address_model.dart';
import 'package:fixit_partner/src/onboarding/data/model/bank_model.dart';



class Onboardingmodel {
  final String phoneNumber;
  final Address addressCurrent;
  final  Address addressPermnt;
  final bool isCurrentAndPermanentAddressSame;
  final String firstName;
  final String lastName;
  final String email;
  final String dob;
  final String orderNotifyConfiguration;
  final BankDetails bank;
  final String experience;
  final String service;
  final double latitude;
  final double longitude;

  Onboardingmodel({
    required this.phoneNumber,
    required this.addressCurrent,
    required this.addressPermnt,
    required this.isCurrentAndPermanentAddressSame,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.dob,
    required this.orderNotifyConfiguration,
    required this.bank,
    required this.experience,
    required this.service,
    required this.latitude,
    required this.longitude,
  });

  /// Converts the `OnboardingEntity object to a JSON.
  Map<String, dynamic> toJson() {
    return {
      "phoneNumber": phoneNumber,
      "currentAddress": {"data": addressCurrent.toJson()},
      "permanentAddress": {"data": addressPermnt.toJson()},
      "isCurrentAndPermanentAddressSame": isCurrentAndPermanentAddressSame,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "dob": dob,
      "orderNotifyConfiguration": orderNotifyConfiguration,
      "bankDetails": bank.toJson(),
      "serviceDetails": {
        "experience": experience,
        "service": service,
      },
      "latitude": latitude,
      "longitude": longitude,
    };
  }


  factory Onboardingmodel.fromJson(Map<String, dynamic> json) {
    return Onboardingmodel(
      phoneNumber: json['phoneNumber'],
      addressCurrent: Address.fromJson(json['currentAddress']['data']),
      addressPermnt: Address.fromJson(json['permanentAddress']['data']),
      isCurrentAndPermanentAddressSame: json['isCurrentAndPermanentAddressSame'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      dob: json['dob'],
      orderNotifyConfiguration: json['orderNotifyConfiguration'],
      bank: BankDetails.fromJson(json['bankDetails']),
      experience: json['serviceDetails']['experience'],
      service: json['serviceDetails']['service'],
      latitude: json['latitude']?.toDouble() ?? 0.0,
      longitude: json['longitude']?.toDouble() ?? 0.0,
    );
  }
}
