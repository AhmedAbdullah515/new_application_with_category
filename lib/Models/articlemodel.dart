class ArticleModel {
  final String author;
  final String title;
  final String description;
  final String imageUrl;
  final String publishdate;
  final String content;

  ArticleModel({
    required this.author,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.publishdate,
    required this.content,
  });
}

class Articles {
  List<ArticleModel> articles;
  Articles({required this.articles});
  factory Articles.fromjson(Map<String, dynamic> json) {
    final templist = json["articles"]
        .map<ArticleModel>(
          (article) => ArticleModel(
            author: article["author"]??"",
            title: article["title"]??"",
            description: article["description"]??"",
            imageUrl: article["urlToImage"]??"",
            publishdate: article["publishedAt"]??"",
            content: article["content"]??"",
          ),
        )
        .toList();
    return Articles(articles: templist);
  }
}
