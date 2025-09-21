import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/Homescreen/actor.dart';

class Actorapi {
  final String _authToken = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE';
  final String _baseUrl = 'https://api.themoviedb.org/3/person/popular?page=1';

  
  Future<List<Actor>> fetchPopularActors() async {
    final response = await http.get(
      Uri.parse(_baseUrl),
      headers: {
        'Authorization': 'Bearer $_authToken',
        'Content-Type': 'application/json;charset=utf-8',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['results'];
      return data.map((item) => Actor.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load popular actors');
    }
  }
}