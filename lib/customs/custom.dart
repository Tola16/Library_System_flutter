import 'package:flutter/material.dart';
import 'package:libraryapp/models/bookmodel.dart';
import 'package:libraryapp/screens/details.dart';

class Custom extends StatelessWidget {
  final BookModel book;
  const Custom({required this.book, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => BookDetails(book: book)),
      ),
      child: Card(
        elevation: 5,
        margin: EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        color: Colors.white,
        child: ListTile(
          leading: Image.network(
            book.image,
            errorBuilder: (context, error, stackTrace) => Icon(Icons.book),
          ),
          title: Text(
            book.title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            "${book.price}\$",
            style: TextStyle(color: Colors.green),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, color: Colors.yellow),
              SizedBox(width: 5),
              Text(book.rating.toString()),
            ],
          ),
        ),
      ),
    );
  }
}
