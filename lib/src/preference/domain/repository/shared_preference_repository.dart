import 'package:fixit_partner/core/utils/typedef.dart';

abstract class SharedPreferenceRepository {
  ResultFuture<bool> set({required String key, required dynamic value});
  ResultFuture<dynamic> get({required String key});
}
