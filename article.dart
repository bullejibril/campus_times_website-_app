// lib/models/article.dart
class Article {
  final String id;
  final String title;
  final String subtitle;
  final String body;
  final String author;
  final String section;
  final DateTime publishedAt;
  final int readMinutes;
  final String? imageColor; // placeholder color hex

  const Article({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.author,
    required this.section,
    required this.publishedAt,
    required this.readMinutes,
    this.imageColor,
  });
}
