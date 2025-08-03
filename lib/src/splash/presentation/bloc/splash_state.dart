part of 'splash_bloc.dart';


// State Class for Splash

abstract class SplashState extends Equatable {
  @override
  List<Object> get props => [];
}

class SplashInitial extends SplashState {}

class SplashLoading extends SplashState {}

class NavigateToHome extends SplashState {}

class NavigateToLogin extends SplashState {}