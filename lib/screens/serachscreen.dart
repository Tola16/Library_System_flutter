import 'package:flutter/material.dart';
import 'package:libraryapp/customs/custom.dart';
import 'package:libraryapp/providers/bookprovider.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Search Screen",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            SearchBar(
              leading: Icon(Icons.search),
              hintText: "Search.....",
              onChanged: (value) {
                context.read<BooksProvider>().bookSearch(value);
              },
            ),
            SizedBox(height: 20),
            Consumer<BooksProvider>(
              builder: (context, value, child) {
                final books = value.searchResults?.books;
                if (books == null) {
                  return const Center();
                } else {
                  return Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemBuilder: (context, index) =>
                          Custom(book: books[index]),
                      itemCount: books.length,
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
