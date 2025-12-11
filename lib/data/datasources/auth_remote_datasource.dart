import 'package:dio/dio.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String name, String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl(this.dio);

  @override
  Future<UserModel> login(String email, String password) async {
    // Mock login - accept any credentials (no backend)
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    return UserModel(
      id: '1',
      email: email,
      name: email.split('@')[0], // Use email prefix as name
      token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  @override
  Future<UserModel> register(String name, String email, String password) async {
    // Mock register - accept any credentials (no backend)
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    return UserModel(
      id: '2',
      email: email,
      name: name,
      token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  @override
  Future<void> logout() async {
    // Mock logout - no backend
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
