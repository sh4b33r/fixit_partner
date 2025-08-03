import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/preference/domain/repository/shared_preference_repository.dart';

class GetPreferenceUsecase {
  final SharedPreferenceRepository sharedPreferenceRepository;

  GetPreferenceUsecase({required this.sharedPreferenceRepository});
  ResultFuture<dynamic> call({required String key}) async {
    return sharedPreferenceRepository.get(key: key);
  }
}
