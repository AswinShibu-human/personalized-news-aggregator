class Article {
  final String title;
  final String description;
  final String image;
  final String url;
  final String publishedAt;
  final String source;
  final String content;

  Article({
    required this.title,
    required this.description,
    required this.image,
    required this.url,
    required this.publishedAt,
    required this.source,
    required this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      image: json["image"] ?? "",
      url: json["url"] ?? "",
      publishedAt: json["publishedAt"] ?? "",
      source: json["source"]?["name"] ?? "",
      content: json["content"] ?? "",
    );
  }
}