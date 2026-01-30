import 'package:dio/dio.dart';
import 'package:news_app/home/model/model.dart';

class Dioclient {
  final Dio dio = Dio();

  Future<List<Article>> getNews(String sort) async {
    try {
      final Response response = await dio.get(
        "https://newsapi.org/v2/everything?q=tesla&from=2025-12-30&sortBy=publishedAt&apiKey=cebe591cba0d48158aa475ac9ecfa0db",
      );
      if (response.statusCode == 200) {
        final data = NewsModel.fromJson(response.data);
        final articlelist = data.articles;
        return articlelist ?? [];
      } else {
        print('error');
        throw Exception("failed to load ${response.statusCode}");
      }
    } catch (e) {
      print("Failed to fetch news: $e");
      throw Exception("failed to load $e");
    }
  }
}
