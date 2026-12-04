import 'package:dio/dio.dart';
import 'package:new_application_with_category/Models/articlemodel.dart';

class Articleservice {
  static Dio dio = Dio();
  static Future<Articles> getnews({required String category}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=a696d55c92db4845928ca6a2418b5269",
      );
      return Articles.fromjson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<Articles> Search({required String title}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&q=$title&apiKey=a696d55c92db4845928ca6a2418b5269",
       
      );
      return Articles.fromjson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
