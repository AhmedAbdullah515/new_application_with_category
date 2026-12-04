import 'package:flutter/material.dart';
import 'package:new_application_with_category/Models/articlemodel.dart';

// ignore: must_be_immutable
class Searchitem extends StatelessWidget {
  ArticleModel article;
  Searchitem({required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        article.imageUrl,
        width: 100,
        height: 100,
        errorBuilder: (context, error, stackTrace) {
          return Icon(Icons.broken_image, size: 40);
        },
      ),
      title: Text(article.title,style: TextStyle(fontSize: 30,fontWeight: .bold,color: Colors.black),),
      subtitle: Text(article.author,style: TextStyle(fontSize: 20,fontWeight: .bold,color: Colors.blueGrey),),
    );
  }
}
