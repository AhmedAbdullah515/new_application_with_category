import 'package:flutter/material.dart';
import 'package:new_application_with_category/Models/articlemodel.dart';
import 'package:new_application_with_category/Screens/detailspage.dart';

// ignore: must_be_immutable
class Newsitem extends StatelessWidget {
  ArticleModel article;
  Newsitem({required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Detailspage(article: article,)),
        );
      },
      child: Card(
        elevation: 10,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Image.network(
                article.imageUrl,
                width: .infinity,
                height: 150,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.broken_image, size: 30);
                },
              ),
              SizedBox(height: 10),
              Text(
                article.title,
                style: TextStyle(fontSize: 30, fontWeight: .bold),
              ),
              SizedBox(height: 10),
              Text(article.description, style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
