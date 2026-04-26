import 'package:flutter/material.dart';
import '../../../data/data_source/news_remote_data_source.dart';
import '../../../data/model/source_model.dart';
import '../../../data/model/news_model.dart';

class NewsProvider extends ChangeNotifier {
  final NewsRemoteDataSource apiService;
  NewsProvider({required this.apiService});

  List<SourceModel> sources = [];
  List<NewsModel> articles = [];
  bool isLoading = false;
  bool isNewsLoading = false;
  String? errorMessage;
  List<NewsModel> searchArticles = [];
  bool isSearchLoading = false;
  int currentPage = 1;
  String lastQuery = "";

  Future<void> loadSources(String categoryName) async {
    isLoading = true;
    errorMessage = null;
    sources = [];
    notifyListeners();

    try {
      var allData = await apiService.getSources(categoryName);

      sources = allData.where((source) {
        return source.category.toLowerCase() == categoryName.toLowerCase();
      }).toList();

      if (sources.isEmpty) {
        errorMessage = "No sources found for $categoryName";
      }
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadNews(String sourceId) async {
    isNewsLoading = true;
    articles =
        []; // تأكدي إن السطر ده موجود عشان الـ UI يعرف إنه بيحمل أخبار "جديدة"
    notifyListeners();

    try {
      articles = await apiService.getNewsBySource(sourceId);
      errorMessage = null; // تصفير الخطأ لو الطلب نجح
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isNewsLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchNews(String query, {bool isNewSearch = true}) async {
    if (query.isEmpty) return;
    if (isNewSearch) {
      currentPage = 1;
      searchArticles = [];
      lastQuery = query;
    } else {
      currentPage++;
    }
    isSearchLoading = true;
    notifyListeners();
    try {
      var results = await apiService.searchNews(query, page: currentPage);
      searchArticles.addAll(results);
    } catch (e) {
      print("Search Error: $e");
    } finally {
      isSearchLoading = false;
      notifyListeners();
    }
  }
}
