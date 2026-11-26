import 'package:flutter/material.dart';
import 'package:libraryapp/customs/custom.dart';
import 'package:libraryapp/providers/bookprovider.dart';
import 'package:libraryapp/screens/serachscreen.dart';

import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan[600],
        centerTitle: true,
        title: Text(
          "Book Store",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Consumer<BooksProvider>(
        builder: (context, value, child) {
          var data = value.books?.books;
          if (data == null) {
            value.getBooks();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return Custom(book: data[index]);
              },
            );
          }
        },
      ),
    );
  }
}
