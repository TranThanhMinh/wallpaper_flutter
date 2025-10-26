import 'package:flutter/material.dart';
import 'package:wallpaper/data/models/post.dart';
import 'package:wallpaper/data/repository/post_repository.dart';

class CategoryPostsViewModel extends ChangeNotifier {
  final PostRepository _postRepository = PostRepository();
  List<Post> list = [];
  bool isLoading = false;
  Future<void> getCategoryPosts({
    int page = 1,
    int number = 10,
     required String category,
  }) async {
    isLoading = true;
    notifyListeners();
    try {
      final reponse = await _postRepository.getCategoryPosts(
        page: page,
        number: number,
        category: category,
      );
      list = reponse;
    } catch (ex) {
      print("${ex}");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
