import 'package:flutter/material.dart';
import 'package:new_application_with_category/Providers/authprovider.dart';
import 'package:new_application_with_category/Screens/categoryscreen.dart';
import 'package:new_application_with_category/Screens/homescreen.dart';
import 'package:new_application_with_category/Wedgets/textfielditem.dart';
import 'package:provider/provider.dart';

class Loginscreen extends StatelessWidget {
  Loginscreen({super.key});
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var providerobject = context.read<Authprovider>();
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: .center,
            children: [
              SizedBox(height: 40),
              Text("Login Page"),
              SizedBox(height: 20),
              Textfielditem(
                controller: emailcontroller,
                lable: "email..",
                prefixIcon: Icon(Icons.email),
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return "enter valid email.";
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              Textfielditem(
                controller: passwordcontroller,
                lable: "password..",
                prefixIcon: Icon(Icons.lock),
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 8) {
                    return "enter valid password..";
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 20, 48, 71),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))
                ),
                onPressed: () async {
                  if (formkey.currentState!.validate()) {
                    await providerobject.UserLogin(
                      email: emailcontroller.text,
                      password: passwordcontroller.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(providerobject.datamodel?.message ?? ""),
                      ),
                    );
                    if (providerobject.datamodel?.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Categoryscreen(),
                        ),
                      );
                    }
                  }
                },
                child: Center(child: Text("Login",style: TextStyle(fontSize: 20,fontWeight: .bold),)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
