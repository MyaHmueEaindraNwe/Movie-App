import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/search.dart';


class SearchApiService {
  final String baseUrl = 'https://api.themoviedb.org/3/search/movie';
  final String token = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE'; 
  Map<int, String> _genreMap = {};

  Future<void> _loadGenres() async {
    final Uri url = Uri.parse('https://api.themoviedb.org/3/genre/movie/list?language=en-US');
    final response = await http.get(url, headers: {
      'Authorization': 'Bearer $token',
    });

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = json.decode(response.body);
      final List genres = jsonResponse['genres'] ?? [];

      _genreMap = {for (var genre in genres) genre['id']: genre['name']};
    }
  }

  Future<List<SearchMovie>> fetchMovies(String query) async {
    try {
      if (_genreMap.isEmpty) {
        await _loadGenres();
      }

      final Uri url = Uri.parse('$baseUrl?query=$query&page=1');
      final response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
      });

      

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List moviesJson = jsonResponse['results'] ?? [];

        if (moviesJson.isEmpty) {
          return [];
        }

        return moviesJson.map((json) => SearchMovie.fromJson(json, _genreMap)).toList();
      } else {
        throw Exception('Failed to load movies');
      }
    } catch (e) {
      return [];
    }
  }
}