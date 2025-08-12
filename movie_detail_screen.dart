import 'package:flutter/material.dart';

class MovieDetailScreen extends StatelessWidget {
  final Map<String, String> movie;

  MovieDetailScreen({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie['name']!),
        backgroundColor: Color(0xFF322D29),
      ),
      body: Center(
        child: Image.network(
          movie['image']!,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
      ),
    );
  }
}
