import 'package:dio/dio.dart';
import 'package:wallpaper/data/models/postresponse.dart';
import 'package:wallpaper/data/services/api_client.dart';



class PostService {
  final Dio _dio = ApiClient.dio;

  Future<PostResponse> fetchPosts({int page = 1, int number = 10}) async {
    try {
      final response = await _dio.get(
        'posts',
        queryParameters: {
          'page': page,
          'number': number,
        },
      );

      return PostResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

    Future<PostResponse> fetchCategoryPosts({int page = 1, int number = 10, required String category}) async {
    try {
      final response = await _dio.get(
        'posts',
        queryParameters: {
          'page': page,
          'number': number,
           'category': category,
        },
      );

      return PostResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}