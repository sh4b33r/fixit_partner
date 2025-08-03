part of "onboarding_bloc.dart";

abstract class OnboardingEvent extends Equatable {}
 class OnboardingSubmitEvent extends OnboardingEvent {
  @override
  List<Object?> get props =>[];
 }
 class OnboardingLoadingEvent extends OnboardingEvent {
  @override
  List<Object?> get props => [];
 }