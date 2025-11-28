import 'package:dio/dio.dart';
import '../domain/video.dart';

class VideoRepository {
  final Dio dio;
  VideoRepository(this.dio);

  Future<List<Video>> list({String? search, String? category}) async {
    final res = await dio.get(
      '/videos',
      queryParameters: {
        if (search?.isNotEmpty == true) 'search': search,
        if (category?.isNotEmpty == true) 'category': category,
      },
    );
    final data = res.data as List;
    return data.map((e) => Video.fromJson(e)).toList();
  }
}
