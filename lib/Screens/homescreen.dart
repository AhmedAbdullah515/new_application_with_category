import 'package:flutter/material.dart';
import 'package:new_application_with_category/Providers/articleprovider.dart';
import 'package:new_application_with_category/Wedgets/newsitem.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class Homescreen extends StatelessWidget {
  String category;
  Homescreen({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 15, 55, 75),
        title: Center(
          child: Text(
            "Daily News",
            style: TextStyle(
              fontSize: 30,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: Consumer<Articleprovider>(
        builder: (context, value, child) {
          final data = value.datamodel?.articles;
          if (data == null) {
            value.GetNews(cat: category);
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Newsitem(article: data[index]);
            },
          );
        },
      ),
    );
  }
}
