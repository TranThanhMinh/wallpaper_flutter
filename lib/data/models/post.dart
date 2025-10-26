import 'author.dart';

class Post {
  final int id;
  final String title;
  final String content;
  final String date;
  final String url;
  final String featuredImage;
  final Author? author;

  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.url,
    required this.featuredImage,
    this.author,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['ID'] ?? 0,
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      date: json['date'] ?? '',
      url: json['URL'] ?? '',
      featuredImage: json['featured_image'] ?? '',
      author: json['author'] != null
          ? Author.fromJson(json['author'])
          : null,
    );
  }
}
