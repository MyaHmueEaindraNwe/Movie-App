class Movie {
  final int id;  
  final double rating;
  final String title;
  final String posterPath;
  final int releaseYear;
  final List<String> genreNames;

  Movie({
    required this.id,  
    required this.rating,
    required this.title,
    required this.posterPath,
    required this.releaseYear,
    required this.genreNames,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],  
      title: json['title'],
      posterPath: json['poster_path'],
      rating: (json['vote_average'] as num).toDouble(),
      releaseYear: (json['release_date'] != null && json['release_date'].isNotEmpty)
          ? DateTime.parse(json['release_date']).year
          : 0,
      genreNames: List<String>.from(json['genre_names'] ?? []),


    );
  }
}