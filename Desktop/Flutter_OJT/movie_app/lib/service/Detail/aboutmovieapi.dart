import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/Details/aboutmovie.dart';

class AboutMovieApi {
  final String baseUrl = 'https://api.themoviedb.org/3/movie';
  final String token =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE';

  Future<AboutMovie> fetchAboutMovie(int movieId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$movieId'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
      
        return AboutMovie.fromJson(data);
      } else {
        
        throw Exception('Failed to load movie overview');
      }
    } catch (e) {
      
      throw Exception('Failed to load movie overview');
    }
  }
}
