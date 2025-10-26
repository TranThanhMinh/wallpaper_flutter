import 'package:wallpaper/data/models/post.dart';

class PostResponse {
  final int found;
  final List<Post> posts;

  PostResponse({required this.found, required this.posts});

  factory PostResponse.fromJson(Map<String, dynamic> json) {
    return PostResponse(
      found: json['found'] ?? 0,
      posts: (json['posts'] as List<dynamic>?)
              ?.map((e) => Post.fromJson(e))
              .toList() ?? [],
    );
  }
}