import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/Homescreen/category.dart';

class CategoryApiService {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String apiKey =
      'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE';

  Future<List<MovieCategory>> fetchMoviesByCategory(int genreId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/discover/movie?with_genres=$genreId&page=1'),
      headers: {
        'Authorization': apiKey,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> results = jsonDecode(response.body)['results'];
      return results.map((movie) => MovieCategory.fromJson(movie)).toList();
    } else {
      throw Exception('Failed to load movies by category');
    }
  }
}