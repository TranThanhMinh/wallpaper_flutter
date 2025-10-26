import 'package:flutter/material.dart';
import 'package:wallpaper/data/models/post.dart';
import 'package:wallpaper/data/repository/post_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final PostRepository postService = PostRepository();
  List<Post> posts = [];
   bool isLoading = false;
  Future<void> loadPost({int page = 1, int number = 12}) async {
     isLoading = true;
    notifyListeners();
    try {
      final response = await postService.getPosts(page: page, number: number);
      posts = response;
    } catch (e) {
      debugPrint('Error loading posts: $e');
    }finally{
       isLoading = false;
      notifyListeners();
    }
  }
}




