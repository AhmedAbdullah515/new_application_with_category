import 'package:flutter/material.dart';
import 'package:new_application_with_category/Screens/searchscreeen.dart';
import 'package:new_application_with_category/Wedgets/categoryitem.dart';

class Categoryscreen extends StatelessWidget {
  Categoryscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 8, 40, 56),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Searchscreeen()),
              );
            },
            icon: Icon(Icons.search_rounded,color: Colors.white,),
          ),
        ],
        title: Center(
          child: Text(
            "Category page",
            style: TextStyle(
              fontSize: 40,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              children: [
                Expanded(child: Categoryitem(text: "sports")),
                SizedBox(width: 6),
                Expanded(child: Categoryitem(text: "Politics")),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: Categoryitem(text: "Science")),
                SizedBox(width: 6),
                Expanded(child: Categoryitem(text: "Business")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
