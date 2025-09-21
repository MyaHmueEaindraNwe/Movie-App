import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/Author/knowfor.dart';

class KnowForApi {
  final String token =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE'; 
  Future<List<KnownFor>> fetchKnownFor(int authorId) async {
    final response = await http.get(
      Uri.parse("https://api.themoviedb.org/3/person/$authorId/movie_credits"),
      headers: {
        'Authorization': 'Bearer $token', 
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<KnownFor> movies = [];
      for (var movie in data['cast']) {
       
        List<int> genreIds = List<int>.from(movie['genre_ids']);
        List<String> genreNames = await _getGenreNames(genreIds);

        
        movies.add(KnownFor.fromJson({
          'id': movie['id'],
          'title': movie['title'],
          'poster_path': movie['poster_path'],
          'vote_average': movie['vote_average'],
          'release_date': movie['release_date'],
          'genre_names': genreNames, 
        }));
      }
      return movies;
    } else {
      throw Exception("Failed to load movies. Status: ${response.statusCode}");
    }
  }

  Future<List<String>> _getGenreNames(List<int> genreIds) async {
    final response = await http.get(
      Uri.parse("https://api.themoviedb.org/3/genre/movie/list?language=en-US"),
      headers: {
        'Authorization': 'Bearer $token', 
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<String> genreNames = [];
      for (var genreId in genreIds) {
        var genre = data['genres']
            .firstWhere((gen) => gen['id'] == genreId, orElse: () => null);
        if (genre != null) {
          genreNames.add(genre['name']);
        }
      }
      return genreNames;
    } else {
      throw Exception("Failed to load genres. Status: ${response.statusCode}");
    }
  }
}
