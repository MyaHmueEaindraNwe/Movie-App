class NowPlayingMovie {
  final int id;
  final String title;
  final String posterPath;
  final String overview;
  final String releaseDate;

  NowPlayingMovie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overview,
    required this.releaseDate,
  });

  factory NowPlayingMovie.fromJson(Map<String, dynamic> json) {
    return NowPlayingMovie(
      id: json['id'],
      title: json['title'],
      posterPath: json['poster_path'] ?? '',
      overview: json['overview'],
      releaseDate: json['release_date'],
    );
  }
}