

import 'package:wallpaper/data/models/post.dart';
import 'package:wallpaper/data/services/post_service.dart';

class PostRepository {
  final PostService _service = PostService();

  Future<List<Post>> getPosts({int page = 1, int number = 10}) async {
    try {
      final response = await _service.fetchPosts(page: page, number: number);
      return response.posts;
    } catch (e) {
      print('Error in PostRepository: $e');
      rethrow;
    }
  }

    Future<List<Post>> getCategoryPosts({int page = 1, int number = 10,required String category}) async {
    try {
      final response = await _service.fetchCategoryPosts(page: page, number: number,category:category);
      return response.posts;
    } catch (e) {
      print('Error in PostRepository: $e');
      rethrow;
    }
  }
}
