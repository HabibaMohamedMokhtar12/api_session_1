class ArticlesList {
  String? status;
  int? totalResults;
  List<Article>? articles;
  ArticlesList(this.status, this.totalResults, this.articles);
  ArticlesList.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    totalResults = json["totalResults"];
    if (json['articles'] != null) {
      articles = <Article>[];
      json['articles'].forEach((v) {
        articles!.add(new Article.fromJson(v));
      });
    }
  }
}

class Article {
  Article(
    this.author,
    this.title,
    this.description,
    this.urlToImage,
    this.publishedAt,
    this.content,
  );
  String? author;
  String? title;
  String? description;
  String? urlToImage;
  String? publishedAt;
  String? content;
  Article.fromJson(Map<String, dynamic> json) {
    author = json["author"];
    title = json["title"];
    description = json["description"];
    urlToImage = json["urlToImage"];
    publishedAt = json["publishedAt"];
    content = json["content"];
  }
}
