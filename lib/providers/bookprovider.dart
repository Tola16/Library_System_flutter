import 'package:flutter/material.dart';
import 'package:libraryapp/models/bookmodel.dart';
import 'package:libraryapp/service/bookservice.dart';

class BooksProvider extends ChangeNotifier {
  Books? books;
  Books? searchResults;

  Future<void> getBooks() async {
    books = await Bookservice.getAll();
    notifyListeners();
  }

  Future<void> bookSearch(String title) async {
    searchResults = await await Bookservice.getByTitle(title);
    notifyListeners();
  }
}
