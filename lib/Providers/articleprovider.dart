import 'package:flutter/foundation.dart';
import 'package:new_application_with_category/Models/articlemodel.dart';
import 'package:new_application_with_category/Services/articleservice.dart';

class Articleprovider extends ChangeNotifier {
  Articles? datamodel;
  Articles? searchmodel;
  Future<void> GetNews({required String cat}) async {
    datamodel = await Articleservice.getnews(category: cat);
    notifyListeners();
  }

  Future<void> SerachByTitle({required String title}) async {
    searchmodel = await Articleservice.Search(title: title);
    notifyListeners();
  }
}
