import 'package:flutter/widgets.dart';
import 'package:new_application_with_category/Models/authmodel.dart';
import 'package:new_application_with_category/Services/authservice.dart';

class Authprovider extends ChangeNotifier {
  Authmodel? datamodel;
  Future<void> UserLogin({
    required String email,
    required String password,
  }) async {
    datamodel = await Authservice.login(email: email, password: password);
    notifyListeners();
  }

  Future<void> UserRegister({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    datamodel = await Authservice.register(
      email: email,
      name: name,
      phone: phone,
      password: password,
    );
    notifyListeners();
  }
}
