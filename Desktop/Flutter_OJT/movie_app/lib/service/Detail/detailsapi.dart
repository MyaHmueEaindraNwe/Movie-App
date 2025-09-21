import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/model/Details/cast.dart';
import 'package:movie_app/model/Details/detail.dart';
import 'package:movie_app/model/Details/reviews.dart';


class DetailsApiService {
  final String token = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxMzAyYjJmNmZhZDlhNjExMDRlOWQ3Zjk2NmIyOTZmZSIsIm5iZiI6MTY3NzUyMjcwMy4yNzYsInN1YiI6IjYzZmNmNzBmMzQ0YThlMDBjZGNkMWMyOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.J-UqeBWBiqek9yZiNXbwlY87m18rEATPDu9DiealdeE';
       
  final String _baseUrl = 'https://api.themoviedb.org/3/movie/';

  Future<MovieDetails> fetchMovieDetails(int movieId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl$movieId?language=en-US'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      return MovieDetails.fromJson(json);
    } else {
      throw Exception('Failed to load movie details. Error: ${response.statusCode}');
    }
  }

  Future<List<MovieReview>> fetchMovieReviews(int movieId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl$movieId/reviews?language=en-US'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body)['results'];
      return data.map((item) => MovieReview.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load movie reviews. Error: ${response.statusCode}');
    }
  }

  Future<List<MovieCast>> fetchMovieCast(int movieId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl$movieId/credits?language=en-US'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body)['cast'];
      return data.map((item) => MovieCast.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load movie cast. Error: ${response.statusCode}');
    }
  }
}