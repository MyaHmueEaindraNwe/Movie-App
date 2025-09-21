import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/Homescreen/nowplaying.dart';

class NowPlayingApiService {
  final String baseUrl = "https://api.themoviedb.org/3/movie/now_playing";
  final String token = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE';  

  Future<List<NowPlayingMovie>> fetchNowPlayingMovies() async {
    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<dynamic> results = data['results'];
      return results.map((movie) => NowPlayingMovie.fromJson(movie)).toList();
    } else {
      throw Exception("Failed to load Now Playing movies");
    }
  }
}