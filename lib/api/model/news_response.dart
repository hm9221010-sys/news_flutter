import 'news.dart';

class NewsResponse {
  String? status;
  int? totalResults;
  List<News>? articles;
  String? code;
  String? message;

  NewsResponse({
    this.status,
    this.totalResults,
    this.articles,
    this.code,
    this.message,
  });

  NewsResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];
    code = json['code'];
    message = json['message'];

    if (json['articles'] != null) {
      articles = [];

      for (var article in json['articles']) {
        articles!.add(
          News.fromJson(article),
        );
      }
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'totalResults': totalResults,
      'code': code,
      'message': message,
      'articles':
          articles?.map((article) => article.toJson()).toList(),
    };
  }
}