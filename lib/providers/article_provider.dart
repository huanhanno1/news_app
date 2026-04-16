import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class ArticleProvider with ChangeNotifier {
  List<Article> _articles = [];
  List<Article> _favorites = [];

  String _search = "";

  bool isLoading = false;

  List<Article> get articles {
    if (_search.isEmpty) return _articles;
    return _articles
        .where((a) => a.title.toLowerCase().contains(_search))
        .toList();
  }

  List<Article> get favorites => _favorites;

  Future<void> fetchArticles() async {
    isLoading = true;
    notifyListeners();

    try {
      _articles = await ApiService.fetchArticles();
    } catch (e) {
      print(e);
    }

    isLoading = false;
    notifyListeners();
  }

  void setSearch(String value) {
    _search = value.toLowerCase();
    notifyListeners();
  }

  void toggleFavorite(Article article) {
    if (_favorites.contains(article)) {
      _favorites.remove(article);
    } else {
      _favorites.add(article);
    }
    notifyListeners();
  }

  bool isFavorite(Article article) {
    return _favorites.contains(article);
  }
}
