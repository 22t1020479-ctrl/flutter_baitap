class Article {
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String url;

  Article({
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      url: json['url'] ?? '',
    );
  }
}
