class KnownFor {
  final int id;
  final String title;
  final String posterPath;
  final double rating;
  final String releaseDate;
  final List<String> genreNames;

  KnownFor({
    required this.title,
    required this.posterPath,
    required this.rating,
    required this.releaseDate,
    required this.genreNames,
    required this.id,
  });

  factory KnownFor.fromJson(Map<String, dynamic> json) {
    return KnownFor(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      posterPath: json['poster_path'] ?? '',
      rating: json['vote_average']?.toDouble() ?? 0.0,
      releaseDate: json['release_date'] ?? '',
      genreNames: List<String>.from(json['genre_names'] ?? []),
    );
  }
}
