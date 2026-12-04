import 'package:flutter/material.dart';
import 'package:new_application_with_category/Providers/articleprovider.dart';
import 'package:new_application_with_category/Providers/authprovider.dart';
import 'package:new_application_with_category/Screens/categoryscreen.dart';
import 'package:new_application_with_category/Screens/signuppage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context)=>Articleprovider()),
      ChangeNotifierProvider(create: (context)=>Authprovider())
      ],
      child:  MaterialApp(
        home: Signuppage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
