import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/preference/domain/repository/shared_preference_repository.dart';

class SetPreferenceUsecase {
  SetPreferenceUsecase({required this.sharedPreferenceRepository});
  final SharedPreferenceRepository sharedPreferenceRepository;
  ResultFuture<bool> call({required String key,required dynamic value})async{
    return sharedPreferenceRepository.set(key: key,value: value);
  }
}