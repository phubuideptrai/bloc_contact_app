import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import 'dart:convert';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearCache();
  Future<void> cacheToken(String token);
  Future<String?> getCachedToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  static const String CACHED_USER = 'CACHED_USER';
  static const String CACHED_TOKEN = 'CACHED_TOKEN';

  AuthLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<void> cacheUser(UserModel user) async {
    await sharedPreferences.setString(CACHED_USER, json.encode(user.toJson()));
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final userString = sharedPreferences.getString(CACHED_USER);
    if (userString != null) {
      return UserModel.fromJson(json.decode(userString));
    }
    return null;
  }

  @override
  Future<void> clearCache() async {
    await sharedPreferences.remove(CACHED_USER);
    await sharedPreferences.remove(CACHED_TOKEN);
  }

  @override
  Future<void> cacheToken(String token) async {
    await sharedPreferences.setString(CACHED_TOKEN, token);
  }

  @override
  Future<String?> getCachedToken() async {
    return sharedPreferences.getString(CACHED_TOKEN);
  }
}
