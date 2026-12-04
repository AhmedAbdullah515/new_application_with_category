import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:new_application_with_category/Providers/authprovider.dart';
import 'package:new_application_with_category/Screens/loginscreen.dart';
import 'package:new_application_with_category/Wedgets/textfielditem.dart';
import 'package:provider/provider.dart';

class Signuppage extends StatelessWidget {
  Signuppage({super.key});
  final namecontroller = TextEditingController();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final phonecontroller = TextEditingController();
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
              SizedBox(height: 40,),
              Text("Signup Page",style: TextStyle(fontSize: 40,fontWeight: .bold),),
              Textfielditem(
                controller: namecontroller,
                lable: "name..",
                prefixIcon: Icon(Icons.person),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "enter valid name";
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              Textfielditem(
                controller: emailcontroller,
                lable: "email..",
                prefixIcon: Icon(Icons.email),
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return "enter valid email";
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),

              Textfielditem(
                controller: passwordcontroller,
                lable: "password..",
                obsecure: true,
                prefixIcon: Icon(Icons.person),
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 8) {
                    return "enter valid pasword";
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              Textfielditem(
                controller: phonecontroller,
                lable: "Phone..",
                prefixIcon: Icon(Icons.mobile_friendly),
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 11) {
                    return "enter valid phone";
                  }
                  return null;
                },
              ),

              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 14, 49, 79),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))
                ),
                onPressed: () async {
                  if (formkey.currentState!.validate()) {
                    await providerobject.UserRegister(
                      name: namecontroller.text,
                      email: emailcontroller.text,
                      password: passwordcontroller.text,
                      phone: phonecontroller.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(providerobject.datamodel?.message ?? ""),
                      ),
                    );
                    if (providerobject.datamodel?.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Loginscreen()),
                      );
                    }
                  }
                },
                child: Center(child: Text("Signup",style: TextStyle(fontSize: 30,fontWeight: .bold,color: Colors.white),)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
