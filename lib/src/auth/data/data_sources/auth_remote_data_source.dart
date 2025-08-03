import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:dartz/dartz_unsafe.dart';
import 'package:dio/dio.dart';
import 'package:fixit_partner/core/errors/error_export.dart';
import 'package:fixit_partner/core/utils/utils_export.dart';
import 'package:fixit_partner/src/auth/data/model/verify_otp_model.dart';
import 'package:fixit_partner/src/auth/domain/entity/verify_otp_entity.dart';

abstract class AuthRemoteDataSource {
  ResultFuture<Map<String, dynamic>> sendOtp({required String phoneNumber});
  ResultFuture<Map<String, dynamic>> verifyotp({required VerifyOtp verifyOtp});
  ResultFuture<Map<String, dynamic>> findPartner(
      {required String phoneNumber, required String accessToken});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSourceImpl(this._dio);

  @override
  ResultFuture<Map<String, dynamic>> sendOtp(
      {required String phoneNumber}) async {
    print(phoneNumber);
    // here we need to call api and return it,
    // it just a dummy return here.

    try {
      final response = await _dio.post('/auth/send-otp',
          data: {"channel": "SMS", "recipient": phoneNumber});
      log(response.statusCode.toString());
      log(response.data.toString());

      final data = await jsonDecode(response.toString());

      if (response.statusCode == 201) {
        return right(data);
      } else {
        return left(APIFailure(
            message: response.statusMessage.toString(),
            statusCode: response.statusCode!));
      }
    } catch (e) {
      log(e.toString());
      // just give dummy statuscode here
      return left(
        APIFailure(message: e.toString(), statusCode: 000),
      );
    }
  }

  @override
  ResultFuture<Map<String, dynamic>> verifyotp(
      {required VerifyOtp verifyOtp}) async {
    // try {
    final verifyOtpModel = VerifyOtpModel(
      otp: verifyOtp.otp,
      requestId: verifyOtp.requestId,
      role: verifyOtp.role,
    );

    try {
      final response =
          await _dio.post('/auth/verify-otp', data: verifyOtpModel.toJson());

      final data = jsonDecode(response.toString());
      log(data.toString());

      if (response.statusCode == 201) {
        // in success state

        return right(data);
      } else {
        return left(APIFailure(
            message: response.statusMessage!,
            statusCode: response.statusCode!));
      }
    } catch (e) {
      return left(APIFailure(message: e.toString(), statusCode: 000));
    }
  }

  @override
  ResultFuture<Map<String, dynamic>> findPartner(
      {required String phoneNumber, required String accessToken}) async {
    try {
      final response = await _dio.get(
        '/partner/find/$phoneNumber',
        options: Options(headers: {
          'Authorization': 'Bearer $accessToken',
        }),
      );
      if (response.statusCode! == 200) {
        return right(await response.data.isEmpty ? {} : response.data);
      } else {
        return left(APIFailure(
            message: response.statusMessage ?? 'Some api error',
            statusCode: response.statusCode ?? 001));
      }
    } on DioException catch (e) {
      return left(APIFailure(message: e.message.toString(), statusCode: 000));
    }
  }
}
