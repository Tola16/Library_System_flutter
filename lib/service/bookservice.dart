import 'dart:async';
import 'dart:core';

import 'package:dio/dio.dart';
import 'package:libraryapp/models/bookmodel.dart';

class Bookservice {
  static Dio dio = Dio();
  static Future<Books> getAll() async {
    Response response = await dio.get(
      "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
    );
    return Books.fromJson(response.data);
  }

  static Future<Books> getByTitle(String title) async {
    Response response = await dio.get(
      "https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title",
    );
    return Books.fromJson(response.data);
  }
}
