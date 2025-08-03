part of 'splash_bloc.dart';


// Event Class for Splash

abstract class SplashEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class OnLoadingEvent extends SplashEvent {}