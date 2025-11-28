import 'package:dio/dio.dart';
import '../../../core/secure_storage.dart';

class AuthRepository {
  final Dio dio;
  final SecureStore store;
  AuthRepository(this.dio, this.store);

  Future<void> login({required String email, required String password}) async {
    final res = await dio.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    final token = res.data['token'] as String;
    await store.saveToken(token);
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await dio.post(
      '/auth/register',
      data: {'name': name, 'email': email, 'password': password},
    );
  }

  Future<void> logout() => store.clearToken();
}
