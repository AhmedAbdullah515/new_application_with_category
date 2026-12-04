import 'package:flutter/material.dart';
import 'package:new_application_with_category/Providers/articleprovider.dart';
import 'package:new_application_with_category/Wedgets/searchitem.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class Searchscreeen extends StatelessWidget {
  Searchscreeen({super.key});

  final titlecontroller = TextEditingController();
  String titlesearch = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 14, 66, 93),
        title: Center(
          child: Text(
            "Search page",
            style: TextStyle(fontSize: 40, fontWeight: .bold),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: .start,
          children: [
            SizedBox(height: 40),

            SizedBox(
              width:500,
              child: TextField(
                controller: titlecontroller,
                decoration: InputDecoration(
                 filled: true,
                 fillColor: const Color.fromARGB(255, 182, 197, 204),
                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))
                ),
                onChanged: (value)
                 {
                  titlesearch = value;
                  if (titlesearch.isEmpty) 
                  {
                    context.read<Articleprovider>().searchmodel = null;
                    context.read<Articleprovider>().notifyListeners();
                    
                  } 
                  else 
                  {
                    context.read<Articleprovider>().SerachByTitle
                    (
                      title: titlesearch,
                    );
                  }
                },
              ),
            ),
              SizedBox(height: 20,),
            Consumer<Articleprovider>(
              builder: (context, value, child) {
                final data = value.searchmodel?.articles;

                if (data == null) {
                  return Center(child: Text("Article Not found Yet!"));
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Searchitem(article: data[index]);
                  },
                  itemCount: data.length,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
