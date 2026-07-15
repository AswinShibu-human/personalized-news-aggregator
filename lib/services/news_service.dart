import 'dart:convert';

import 'package:http/http.dart' as http;

import '../helpers/constants.dart';
import '../models/article.dart';

class NewsService {
  // Fetch Top Headlines
  Future<List<Article>> getTopHeadlines(
      String category,
      String country,
      ) async {

    final url = Uri.parse(
      "${AppConstants.baseUrl}/top-headlines?"
      "category=$category"
      "&lang=en"
      "&country=$country"
      "&max=20"
      "&apikey=${AppConstants.apiKey}",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      List articles = body["articles"];

      return articles
          .map<Article>((article) => Article.fromJson(article))
          .toList();
    } else {
      throw Exception("Failed to load news");
    }
  }

  // Search News
  Future<List<Article>> searchNews(
      String query,
      String country,
      ) async {

    final url = Uri.parse(
      "${AppConstants.baseUrl}/search?"
      "q=$query"
      "&lang=en"
      "&country=$country"
      "&max=20"
      "&apikey=${AppConstants.apiKey}",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      List articles = body["articles"];

      return articles
          .map<Article>((article) => Article.fromJson(article))
          .toList();
    } else {
      throw Exception("Failed to search news");
    }
  }
}