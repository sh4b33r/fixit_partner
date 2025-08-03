import 'package:equatable/equatable.dart';
import 'package:fixit_partner/src/preference/domain/usecase/get_preference_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final GetPreferenceUsecase getPreferenceUsecase;

  SplashBloc({required this.getPreferenceUsecase}) : super(SplashInitial()) {
    // On splashLoading Event
    on<OnLoadingEvent>((event, emit) async {
      emit(SplashLoading());
      final result = await getPreferenceUsecase(key: 'accessToken');
// just give a 2 sec delay
      await Future.delayed(const Duration(seconds: 2));

      result.fold(
        (l) => emit(NavigateToLogin()),
        (r) {
          if(r == null){
            emit(NavigateToLogin());
          }else{
          r.isNotEmpty ? emit(NavigateToHome()) : emit(NavigateToLogin());
          }
        },
      );
    });
  }
}
