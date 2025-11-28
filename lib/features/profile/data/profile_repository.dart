import 'package:dio/dio.dart';

class ProfileRepository {
  final Dio dio;
  ProfileRepository(this.dio);

  Future<Map<String, dynamic>> me() async {
    final res = await dio.get('/users');
    return (res.data as List).first;
  }

  Future<void> updateMe({String? name, String? email}) async {
    await dio.put(
      '/users/me',
      data: {if (name != null) 'name': name, if (email != null) 'email': email},
    );
  }
}
