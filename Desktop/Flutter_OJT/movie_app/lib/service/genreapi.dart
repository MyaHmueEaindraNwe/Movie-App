import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:movie_app/model/genre.dart';

class GenreApiService {
  final String token =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE';
  final String baseUrl = 'https://api.themoviedb.org/3/genre/movie/list';

  Future<List<Genre>> fetchGenres() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl?language=en-US'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

     

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data.containsKey('genres')) {
          final List<dynamic> genresJson = data['genres'];
          return genresJson.map((json) => Genre.fromJson(json)).toList();
        } else {
          throw Exception(
              'Invalid response structure: "genres" key not found.');
        }
      } else {
        throw Exception(
            'Failed to load genres. Status code: ${response.statusCode}');
      }
    } catch (e) {
      
      rethrow;
    }
  }
}
