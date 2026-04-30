import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/data_source/news_remote_data_source.dart';
import '../../../../data/model/news_model.dart';


abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoadingMore extends SearchState {}

class SearchSuccess extends SearchState {
  final List<NewsModel> articles;
  SearchSuccess(this.articles);
}

class SearchError extends SearchState {
  final String message;
  SearchError(this.message);
}
class SearchCubit extends Cubit<SearchState> {
  final NewsRemoteDataSource apiService;
  SearchCubit(this.apiService) : super(SearchInitial());

  List<NewsModel> allArticles = [];
  int currentPage = 1;
  String lastQuery = "";

  Future<void> searchNews(String query, {bool isNewSearch = true}) async {
    if (query.isEmpty) return;

    if (isNewSearch) {
      currentPage = 1;
      allArticles = [];
      lastQuery = query;
      emit(SearchLoading());
    } else {
      currentPage++;
      emit(SearchLoadingMore());
    }

    try {
      final results = await apiService.searchNews(query, page: currentPage);
      allArticles.addAll(results);
      emit(SearchSuccess(List.from(allArticles)));
    } catch (e) {
      emit(SearchError(e.toString()));
    }
  }
}