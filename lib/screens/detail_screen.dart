import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/article.dart';
import '../providers/article_provider.dart';

class DetailScreen extends StatelessWidget {
  final Article article;

  DetailScreen(this.article);

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ArticleProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Chi tiết")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article.title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(article.body),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                provider.toggleFavorite(article);
              },
              child: Text(
                provider.isFavorite(article) ? "Bỏ yêu thích" : "Yêu thích",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
