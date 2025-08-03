import 'package:fixit_partner/src/onboarding/domain/usecase/onboarding_submit_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final OnboardingDataSubmitUsecase onboardingDataSubmitUsecase;
  String? service;

  OnboardingBloc({required this.onboardingDataSubmitUsecase})
      : super(OnboardingInitialState()) {
    on<OnboardingSubmitEvent>(
        (event, emit) => _onBoardingSubmitData(event: event, emit: emit));
  }
}

_onBoardingSubmitData(
    {required OnboardingEvent event, required Emitter<OnboardingState> emit}) {}
