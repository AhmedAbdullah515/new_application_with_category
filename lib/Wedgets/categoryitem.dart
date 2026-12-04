import 'package:flutter/material.dart';
import 'package:new_application_with_category/Providers/articleprovider.dart';
import 'package:new_application_with_category/Screens/homescreen.dart';
import 'package:provider/provider.dart';

class Categoryitem extends StatelessWidget {
  final String text;

  // ignore: prefer_const_constructors_in_immutables
  Categoryitem({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () 
      {
        context.read<Articleprovider>().datamodel = null;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Homescreen(category: text.toLowerCase(),)),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),

        elevation: 10,
         child:Center(child: Text(text,style: TextStyle(fontSize: 30,fontWeight: .bold,color: Colors.black),)),
        ),
    );
  }
}
