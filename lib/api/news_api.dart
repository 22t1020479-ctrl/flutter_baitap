import 'package:BAI02/models/article.dart';
import 'package:dio/dio.dart';

class NewsAPI {
  final Dio _dio = Dio();

  final String apiKey = '70064a8e63754d9da0c629090b653524'; // API key của bạn

Future<List<Article>> getTopHeadlines() async {
  final url =
  'https://newsapi.org/v2/everything'
  '?q=flutter'
  '&language=en'
  '&sortBy=publishedAt'
  '&apiKey=70064a8e63754d9da0c629090b653524';


  try {
    final response = await _dio.get(url);

    print('STATUS: ${response.statusCode}');
    print('DATA: ${response.data}'); // 👈 RẤT QUAN TRỌNG

    final List articles = response.data['articles'];
    return articles.map((e) => Article.fromJson(e)).toList();
  } catch (e) {
    print('API ERROR: $e');
    rethrow;
  }
}

}

final newsAPI = NewsAPI();
