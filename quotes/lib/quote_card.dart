import 'package:flutter/material.dart';
import 'quote.dart';

class QuoteCard extends StatelessWidget {

  final Quote quote;
  final VoidCallback delete;
  final VoidCallback like;
  const QuoteCard({Key? key,  required this.quote, required this.delete, required this.like }) : super(key: key);

  Color cardColor(String category) {
    Color c = Colors.grey;
    switch (category){
      case 'Inspirational':
        c = Colors.blue;
        break;
      case 'Declaration':
        c = Colors.green;
        break;
      case 'Wisdom':
        c = Colors.amber;
        break;
    }
    return c;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
        margin: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0),
        color: cardColor(quote.category),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                quote.text,
                style: TextStyle(
                  fontSize: 18.0,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 6.0),
              Text(
                quote.author,
                style: TextStyle(
                  fontSize: 14.0,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 6.0),
              Text(
                quote.category,
                style: TextStyle(
                  fontSize: 14.0,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8.0),
              TextButton.icon(
                onPressed: delete,
                label: Text('delete quote'),
                icon: Icon(Icons.delete),
              ),
              SizedBox(height: 8.0),
              TextButton.icon(
                onPressed: like,
                label: Text('${quote.likes}'),
                icon: Icon(Icons.thumb_up),
              ),
            ],
          ),
        )
    );
  }
}