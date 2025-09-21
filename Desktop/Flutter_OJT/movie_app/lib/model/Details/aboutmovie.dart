class AboutMovie {
  final String overview;

  AboutMovie({
    required this.overview,
  });

  factory AboutMovie.fromJson(Map<String, dynamic> json) {
    return AboutMovie(
      overview: json['overview'] ?? 'No overview available',
    );
  }
}
