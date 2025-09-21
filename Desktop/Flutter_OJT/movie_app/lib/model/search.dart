class SearchMovie {
  final int id;
  final String title;
  final String posterPath;
  final double rating;
  final String releaseYear;
  final List<String> genreNames;

  SearchMovie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.rating,
    required this.releaseYear,
    required this.genreNames,
  });

  factory SearchMovie.fromJson(Map<String, dynamic> json, Map<int, String> genreMap) {
    return SearchMovie(
      id: json['id'],
      title: json['title'] ?? 'No Title',
      posterPath: json['poster_path'] ?? '',
      rating: (json['vote_average'] as num).toDouble(),
      releaseYear: (json['release_date'] != null && json['release_date'].isNotEmpty)
          ? json['release_date'].substring(0, 4)
          : 'Unknown',
      genreNames: (json['genre_ids'] as List<dynamic>?)
              ?.map((id) => genreMap[id] ?? 'Unknown')
              .toList() ??
          [],
    );
  }
}