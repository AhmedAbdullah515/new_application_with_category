import 'package:flutter/material.dart';
import 'package:new_application_with_category/Models/articlemodel.dart';

// ignore: must_be_immutable
class Detailspage extends StatelessWidget
 {
  ArticleModel article;
  Detailspage({required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 19, 43, 55),
        title: Center(
          child: Text(
            article.title,
            style: TextStyle(
              fontSize: 40,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Card(
          elevation: 10,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 60,),
              Image.network(
                article.imageUrl,
                width: .infinity,
                height: 200,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.broken_image, size: 60);
                },
              ),
              Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      article.title,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: .bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      article.description,
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                    SizedBox(height: 20),
                    Wrap(
                      children: [
                        Icon(Icons.person, size: 30),
                        SizedBox(width: 4),
                        Text(
                          article.author,
                          style: TextStyle(fontSize: 20, fontWeight: .bold),
                        ),
                        SizedBox(width: 6),
                        Text(
                          article.publishdate,
                          style: TextStyle(fontSize: 20, fontWeight: .bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
