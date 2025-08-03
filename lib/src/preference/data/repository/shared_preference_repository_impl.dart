import 'package:dartz/dartz.dart';
import 'package:fixit_partner/core/utils/typedef.dart';
import 'package:fixit_partner/src/preference/domain/repository/shared_preference_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceRepositoryImpl implements SharedPreferenceRepository {
  @override
  ResultFuture<bool> set({required String key, required value}) async {
    final prefs = await _getSharedPreferences();
    if (value is int) {
      return right(await prefs.setInt(key, value));
    } else if (value is String) {
      return right(await prefs.setString(key, value));
    } else if (value is bool) {
      return right(await prefs.setBool(key, value));
    } else if (value is double) {
      return right(await prefs.setDouble(key, value));
    }
    return right(false);
  }

  @override
  ResultFuture<dynamic> get({required String key}) async {
    final prefs = await _getSharedPreferences();
    return right(prefs.get(key));
  }

  Future<SharedPreferences> _getSharedPreferences() async =>
      await SharedPreferences.getInstance();
}
