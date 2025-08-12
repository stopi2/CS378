import 'package:flutter/material.dart';

class MovieInfoScreen extends StatelessWidget {
  final Map<String, String> movie;

  MovieInfoScreen({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${movie['name']} Details'),
        backgroundColor: Color(0xFF322D29),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Director: ${movie['director']}',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF322D29)),
            ),
            SizedBox(height: 10),
            Text(
              'Stars: ${movie['stars']}',
              style: TextStyle(fontSize: 14, color: Color(0xFF322D29)),
            ),
            SizedBox(height: 10),
            Text(
              'Duration: ${movie['duration']}',
              style: TextStyle(fontSize: 14, color: Color(0xFF322D29)),
            ),
          ],
        ),
      ),
    );
  }
}
