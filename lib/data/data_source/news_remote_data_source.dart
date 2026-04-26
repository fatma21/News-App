import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../model/news_model.dart';
import '../model/source_model.dart';


class NewsRemoteDataSource {
  final http.Client client;
  NewsRemoteDataSource({required this.client});

  Future<List<SourceModel>> getSources(String category) async {
    final String url = "https://${ApiConstants.baseUrl}${ApiConstants.sourcesEndpoint}"
        "?apiKey=${ApiConstants.apiKey}"
        "&category=$category";

    try {
      final response = await client.get(Uri.parse(url));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        List<dynamic> sourcesJson = data['sources'];
        return sourcesJson.map((json) => SourceModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load sources: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Network Error: $e");
    }
  }

  Future<List<NewsModel>> getNewsBySource(String sourceId) async {
    final Uri url = Uri.https(ApiConstants.baseUrl, "/v2/everything", {
      'sources': sourceId,
      'apiKey': ApiConstants.apiKey,
    });

    try {
      final response = await client.get(url);
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final List<dynamic> articlesJson = data['articles'];
        return articlesJson.map((json) => NewsModel.fromJson(json)).toList();
      } else {
        throw Exception("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Network Error: $e");
    }
  }

  Future<List<NewsModel>> searchNews(String query, {int page = 1}) async {
    final Uri url = Uri.https(ApiConstants.baseUrl, "/v2/everything", {
      'q': query,
      'pageSize': '20',
      'page': '$page',
      'apiKey': ApiConstants.apiKey,
      'language': 'en',
    });

    try {
      final response = await client.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final List<dynamic> articlesJson = data['articles'];

        return articlesJson.map((json) => NewsModel.fromJson(json)).toList();
      } else if (response.statusCode == 426) {
        throw Exception("Pagination limit reached on free tier.");
      } else {
        throw Exception("Search Error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Network Error: $e");
    }
  }
}