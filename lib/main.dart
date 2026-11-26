import 'package:flutter/material.dart';
import 'package:libraryapp/providers/bookprovider.dart';
import 'package:libraryapp/screens/homepage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => BooksProvider()..getBooks(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Homepage(),
      ),
    ),
  );
}
