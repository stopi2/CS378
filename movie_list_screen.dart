import 'package:flutter/material.dart';
import 'movie_detail_screen.dart';
import 'movie_info_screen.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Favorite Movies',
      theme: ThemeData(
        primaryColor: Color(0xFF72383D),
        scaffoldBackgroundColor: Color(0xFFEFE9E1),
        appBarTheme: AppBarTheme(
          color: Color(0xFF322D29),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF322D29)),
          bodyMedium: TextStyle(color: Color(0xFF322D29)),
        ),
        iconTheme: IconThemeData(color: Color(0xFF72383D)),
      ),
      home: MovieListScreen(),
    );
  }
}


class MovieListScreen extends StatelessWidget {
  // List of movies with details as maps
  final List<Map<String, String>> movies = [
    {
      "name": "The Imitation Game",
      "type": "Drama · Thriller · 2014",
      "director": "Morten Tyldum",
      "year": "2014",
      "image": "https://m.media-amazon.com/images/M/MV5BNjI3NjY1Mjg3MV5BMl5BanBnXkFtZTgwMzk5MDQ3MjE@._V1_.jpg",
      "imdbUrl": "https://www.imdb.com/title/tt2084970/",
      "wikipediaUrl": "https://en.wikipedia.org/wiki/The_Imitation_Game",
      "stars": "Benedict Cumberbatch, Keira Knightley",
      "duration": "1h 53m"
    },
    {
      "name": "Inception",
      "type": "Action · Sci-Fi · 2010",
      "director": "Christopher Nolan",
      "year": "2010",
      "image": "https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_.jpg",
      "imdbUrl": "https://www.imdb.com/title/tt1375666/",
      "wikipediaUrl": "https://en.wikipedia.org/wiki/Inception",
      "stars": "Leonardo DiCaprio, Joseph Gordon-Levitt",
      "duration": "2h 28m"
    },
    {
      "name": "Interstellar",
      "type": "Sci-Fi · Adventure · 2014",
      "director": "Christopher Nolan",
      "year": "2014",
      "image": "https://resizing.flixster.com/-XZAfHZM39UwaGJIFWKAE8fS0ak=/v3/t/assets/p10543523_p_v8_as.jpg",
      "imdbUrl": "https://www.imdb.com/title/tt0816692/",
      "wikipediaUrl": "https://en.wikipedia.org/wiki/Interstellar_(film)",
      "stars": "Matthew McConaughey, Anne Hathaway",
      "duration": "2h 49m"
    },
    {
      "name": "Jurassic World",
      "type": "Action · Sci-Fi · Adventure · 2015",
      "director": "Colin Trevorrow",
      "year": "2015",
      "image": "https://m.media-amazon.com/images/M/MV5BNzBhNzlkM2UtZTQyOC00NjUyLTkzMmMtNDQ1YTM5N2NmMGE5XkEyXkFqcGc@._V1_.jpg",
      "imdbUrl": "https://www.imdb.com/title/tt0369610/",
      "wikipediaUrl": "https://en.wikipedia.org/wiki/Jurassic_World",
      "stars": "Chris Pratt, Bryce Dallas Howard",
      "duration": "2h 4m"
    },
    {
      "name": "The Hunger Games",
      "type": "Action · Sci-Fi · Thriller · 2012",
      "director": "Gary Ross",
      "year": "2012",
      "image": "https://crafters.com.tr/posters/the_hunger_games_movie_poster.jpg",
      "imdbUrl": "https://www.imdb.com/title/tt1392170/",
      "wikipediaUrl": "https://en.wikipedia.org/wiki/The_Hunger_Games_(film)",
      "stars": "Jennifer Lawrence, Josh Hutcherson, Liam Hemsworth",
      "duration": "2h 22m"
    },
    {
      "name": "Red Notice",
      "type": "Action · Comedy · Crime · 2021",
      "director": "Rawson Marshall Thurber",
      "year": "2021",
      "image": "https://image.tmdb.org/t/p/original/jLfyJuRsFcDflYHCcEfAmFKRaRS.jpg",
      "imdbUrl": "https://www.imdb.com/title/tt7991608/",
      "wikipediaUrl": "https://en.wikipedia.org/wiki/Red_Notice_(film)",
      "stars": "Dwayne Johnson, Ryan Reynolds, Gal Gadot",
      "duration": "1h 58m"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite Movies'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailScreen(movie: movie),
                ),
              );
            },
            onLongPress: () {
              _showPopupMenu(context, movie);
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: BoxDecoration(
                color: Color(0xFFD1C7BD),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Color(0xFFD9D9D9)),
              ),
              child: Row(
                children: [
                  Image.network(
                    movie['image']!,
                    width: 100,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie['name']!,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF322D29)),
                      ),
                      Text(
                        movie['type']!,
                        style: TextStyle(fontSize: 14, color: Color(0xFF72383D)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showPopupMenu(BuildContext context, Map<String, String> movie) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.info, color: Color(0xFF72383D)),
              title: Text('View Details', style: TextStyle(color: Color(0xFF322D29))),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieInfoScreen(movie: movie),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.link, color: Color(0xFF72383D)),
              title: Text('Wikipedia Page', style: TextStyle(color: Color(0xFF322D29))),
              onTap: () async {
                await _launchUrl(context, movie['wikipediaUrl']!);
              },
            ),
            ListTile(
              leading: Icon(Icons.movie, color: Color(0xFF72383D)),
              title: Text('IMDb Page', style: TextStyle(color: Color(0xFF322D29))),
              onTap: () async {
                await _launchUrl(context, movie['imdbUrl']!);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _launchUrl(BuildContext context, String url) async {
    final Uri uri = Uri.parse(Uri.encodeFull(url));
    try {
      bool launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched) {
        await launchUrl(uri, mode: LaunchMode.inAppWebView);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch $url')),
      );
    }
  }
}
