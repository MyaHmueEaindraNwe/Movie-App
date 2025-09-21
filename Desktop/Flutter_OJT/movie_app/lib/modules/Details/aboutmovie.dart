import 'package:flutter/material.dart';
import 'package:movie_app/model/Details/aboutmovie.dart';
import 'package:movie_app/service/Detail/aboutmovieapi.dart';

class AboutMoviePage extends StatefulWidget {
  final int movieId;

  AboutMoviePage({required this.movieId});

  @override
  _AboutMoviePageState createState() => _AboutMoviePageState();
}

class _AboutMoviePageState extends State<AboutMoviePage> {
  late Future<AboutMovie> aboutMovie;

  @override
  void initState() {
    super.initState();
    aboutMovie = AboutMovieApi().fetchAboutMovie(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<AboutMovie>(
        future: aboutMovie,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Failed to load overview'));
          } else if (snapshot.hasData) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                snapshot.data!.overview,
                style: TextStyle(fontSize: 16.0),
                textAlign: TextAlign.justify,
              ),
            );
          } else {
            return Center(child: Text('No overview available'));
          }
        },
      ),
    );
  }
}
