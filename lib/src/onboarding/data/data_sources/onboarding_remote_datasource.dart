import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/onboarding/domain/entity/onboarding_entity.dart';

import '../../../../core/errors/failure.dart';
import '../model/onboarding_model.dart';

abstract class OnboardingRemoteDatasource {
  ResultFuture<Map<String, dynamic>> submitOnboardingData(
      {required OnboardingEntity partnerData});
}

class OnboardingRemoteDatasourceimpl implements OnboardingRemoteDatasource {
  OnboardingRemoteDatasourceimpl(this._dio);
  final Dio _dio;

  @override
  ResultFuture<Map<String, dynamic>> submitOnboardingData(
      {required OnboardingEntity partnerData}) async {
    try {
      // Creating  the  request body --------
      // final Onboardingmodel requestbody=Onboardingmodel(phoneNumber: phoneNumber, addressCurrent: addressCurrent, addressPermnt: addressPermnt, isCurrentAndPermanentAddressSame: isCurrentAndPermanentAddressSame, firstName: firstName, lastName: lastName, email: email, dob: dob, orderNotifyConfiguration: orderNotifyConfiguration, bank: bank, experience: experience, service: service, latitude: latitude, longitude: longitude).toJson();

      final requestBody = {
        "phoneNumber": partnerData.phoneNumber,
        "currentAddress": {
          "data": {
            "houseInfo": partnerData.addressCurrent.houseInfo,
            "localityInfo": partnerData.addressCurrent.localityInfo,
            "pinCode": partnerData.addressCurrent.pinCode,
            "city": partnerData.addressCurrent.city,
            "state": partnerData.addressCurrent.state,
          }
        },
        "isCurrentAndPermanentAddressSame":
            partnerData.isCurrentAndPermanentAddressSame,
        "permanentAddress": {
          "data": {
            "houseInfo": partnerData.addressPermnt.houseInfo,
            "localityInfo": partnerData.addressPermnt.localityInfo,
            "pinCode": partnerData.addressPermnt.pinCode,
            "city": partnerData.addressPermnt.city,
            "state": partnerData.addressPermnt.state,
          }
        },
        "firstName": partnerData.firstName,
        "lastName": partnerData.lastName,
        "email": partnerData.email,
        "dob": partnerData.dob,
        "orderNotifyConfiguration": partnerData.orderNotifyConfiguration,
        "bankDetails": {
          "accountNumber": partnerData.bank.accountNumber,
          "ifsc": partnerData.bank.ifsc,
          "primary": partnerData.bank.primary,
          "bankName": partnerData.bank.bankName,
        },
        "serviceDetails": {
          "experience": partnerData.experience.toString(),
          "service": partnerData.service
        },
        "latitude": 0,
        "longitude": 0
      };

      // Make the POST request
      final response = await _dio.post('/partner/create', data: requestBody);

      if (response.statusCode == 201) {
        return right(response.data);
      } else {
        return left(APIFailure(
          message: response.statusMessage ?? "Unknown error",
          statusCode: response.statusCode ?? 0,
        ));
      }
    } catch (e) {
      return left(
        APIFailure(message: e.toString(), statusCode: 0),
      );
    }
  }
}
