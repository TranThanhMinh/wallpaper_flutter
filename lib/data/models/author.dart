class Author {
  final int id;
  final String name;
  final String avatarUrl;

  Author({
    required this.id,
    required this.name,
    required this.avatarUrl,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['ID'] ?? 0,
      name: json['name'] ?? '',
      avatarUrl: json['avatar_URL'] ?? '',
    );
  }
}
