import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/Author/overview.dart';

class OverviewApi {
  final String token = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE'; 
  final String baseUrl = 'https://api.themoviedb.org/3/person/';

  Future<Overview> fetchOverview(int authorId) async {
    final response = await http.get(
      Uri.parse('$baseUrl$authorId'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json;charset=utf-8',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Overview.fromJson(data);
    } else {
      throw Exception('Failed to load overview');
    }
  }
}