import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/article_provider.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ArticleProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Yêu thích")),
      body: provider.favorites.isEmpty
          ? Center(child: Text("Chưa có bài yêu thích"))
          : ListView.builder(
              itemCount: provider.favorites.length,
              itemBuilder: (context, index) {
                var a = provider.favorites[index];
                return ListTile(title: Text(a.title), subtitle: Text(a.body));
              },
            ),
    );
  }
}
