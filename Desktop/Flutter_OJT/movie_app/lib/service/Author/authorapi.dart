import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/Author/author.dart';

class AuthorApi {
  final String _baseUrl = 'https://api.themoviedb.org/3/person/';
  final String _token =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE';

  Future<Author> fetchAuthorDetails(int authorId) async {
    try {
      final url = Uri.parse('$_baseUrl$authorId');
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        return Author.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load author details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching author details: $e');
    }
  }
}