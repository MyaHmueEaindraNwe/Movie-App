// class MovieCategory {
//   final int id;
//   final String title;
//   final String posterPath;

//   MovieCategory(
//       { required this.posterPath, required this.id,required this.title});

//   factory MovieCategory.fromJson(Map<String, dynamic> json) {
//     return MovieCategory(
//       id: json['id'],
//       title: json['title'],
//       posterPath: json['poster_path'],
//     );
//   }
// }

import 'package:equatable/equatable.dart';

class MovieCategory extends Equatable {
  final int id;
  final String title;
  final String posterPath;

  MovieCategory({
    required this.id,
    required this.title,
    required this.posterPath,
  });

  factory MovieCategory.fromJson(Map<String, dynamic> json) {
    return MovieCategory(
      id: json['id'],
      title: json['title'],
      posterPath: json['poster_path'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, title, posterPath];
}