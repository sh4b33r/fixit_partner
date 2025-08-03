import 'package:dio/dio.dart';
import 'package:fixit_partner/core/utils/utils_export.dart';
import 'package:fixit_partner/src/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:fixit_partner/src/auth/data/repository/auth_repository_impl.dart';
import 'package:fixit_partner/src/auth/domain/repository/auth_repository.dart';
import 'package:fixit_partner/src/auth/domain/usecase/find_partner_usecase.dart';
import 'package:fixit_partner/src/auth/domain/usecase/send_otp_usecase.dart';
import 'package:fixit_partner/src/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:fixit_partner/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:fixit_partner/src/onboarding/data/data_sources/onboarding_remote_datasource.dart';
import 'package:fixit_partner/src/onboarding/data/repository/onboarding_respository_impl.dart';
import 'package:fixit_partner/src/onboarding/domain/usecase/onboarding_submit_usecase.dart';
import 'package:fixit_partner/src/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:fixit_partner/src/preference/data/repository/shared_preference_repository_impl.dart';
import 'package:fixit_partner/src/preference/domain/repository/shared_preference_repository.dart';
import 'package:fixit_partner/src/preference/domain/usecase/get_preference_usecase.dart';
import 'package:fixit_partner/src/preference/domain/usecase/set_preference_usecase.dart';
import 'package:get_it/get_it.dart';

import '../../src/onboarding/domain/repository/onboarding_repository.dart';

final sl = GetIt.instance;

Future<void> initGetIt() async {
  sl

    // Bloc-------
    ..registerLazySingleton<AuthBloc>(
      () => AuthBloc(
          findPartnerUsecase: sl(),
          sendOtpUsecase: sl(),
          verifyOtpUsecase: sl(),
          setPreferenceUsecase: sl()),
    )
    // Usecases-------
    ..registerFactory<SendOtpUsecase>(
        () => SendOtpUsecase(authRepository: sl()))
    ..registerFactory<VerifyOtpUsecase>(
      () => VerifyOtpUsecase(authRepository: sl()),
    )
    //find partner
    ..registerFactory<FindPartnerUsecase>(
      () => FindPartnerUsecase(authRepository: sl()),
    )
    // prefrence registration
    ..registerFactory<SetPreferenceUsecase>(
      () => SetPreferenceUsecase(sharedPreferenceRepository: sl()),
    )
    ..registerFactory<GetPreferenceUsecase>(
      () => GetPreferenceUsecase(sharedPreferenceRepository: sl()),
    )
    ..registerFactory<SharedPreferenceRepository>(
      () => SharedPreferenceRepositoryImpl(),
    )

    // Repositories ----
    ..registerFactory<AuthRepository>(
        () => AuthRepositoryImpl(authRemoteDataSource: sl()))

    // Data Source ----
    ..registerFactory<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()),
    )

    // instance of dio
    ..registerLazySingleton<Dio>(
      () {
        final dio = Dio();
        dio.options.headers = {
          'Content-Type': 'application/json',
        };
        dio.options.baseUrl = kBaseUrl;
        return dio;
      },
    )
    // onborading bloc--
    ..registerLazySingleton<OnboardingBloc>(
        () => OnboardingBloc(onboardingDataSubmitUsecase: sl()))

    // onborading usecase--
    ..registerFactory<OnboardingDataSubmitUsecase>(
        () => OnboardingDataSubmitUsecase(onBoardingRepository: sl()))

    // onborading Respository--
    ..registerFactory<OnboardingRepository>(
        () => OnboardingRespositoryImpl(onboardingRemoteDatasource: sl()))

    // onborading remotedatasource--
    ..registerFactory<OnboardingRemoteDatasource>(
        () => OnboardingRemoteDatasourceimpl(sl()));
}
