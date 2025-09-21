class MovieDetails {
  final int id;
  final String title;
  final String backdropUrl;
  final String posterUrl;
  final int releaseYear;
  final double rating;
  final List<String> genreNames;

  MovieDetails({
    required this.id,
    required this.title,
    required this.backdropUrl,
    required this.posterUrl,
    required this.releaseYear,
    required this.rating,
    required this.genreNames,
  });

  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    int year = 0;
    if (json['release_date'] != null && json['release_date'] is String) {
      try {
        year = DateTime.parse(json['release_date']).year;
      } catch (e) {
        year = 0;
      }
    }

    String backdrop = json['backdrop_path'] != null
        ? 'https://image.tmdb.org/t/p/w500${json['backdrop_path']}'
        : '';
    String poster = json['poster_path'] != null
        ? 'https://image.tmdb.org/t/p/w500${json['poster_path']}'
        : '';
    List<String> genres = [];
    if (json['genres'] != null) {
      genres = (json['genres'] as List)
          .map((genre) => genre['name'] as String)
          .toList();
    }
        
    return MovieDetails(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      backdropUrl: backdrop,
      posterUrl: poster,
      releaseYear: year,
      rating: (json['vote_average'] as num).toDouble(),
      genreNames: genres,
    );
  }

  get posterPath => null;
}