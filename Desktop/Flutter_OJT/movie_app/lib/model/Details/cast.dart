class MovieCast {
  final int id;
  final String name;
  final String character;
  final String profileUrl;
  final int gender; 
  final String knownForDepartment; 
  final double popularity; 
  final String birthDate;

  MovieCast({
    required this.id,
    required this.name,
    required this.character,
    required this.profileUrl,
    required this.gender,
    required this.knownForDepartment,
    required this.popularity,
    required this.birthDate,
  });

  factory MovieCast.fromJson(Map<String, dynamic> json) {
    return MovieCast(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      character: json['character'] ?? 'Unknown',
      profileUrl: json['profile_path'] != null
          ? 'https://image.tmdb.org/t/p/w500${json['profile_path']}'
          : '',
      gender: json['gender'] ?? 0,
      knownForDepartment: json['known_for_department'] ?? 'Unknown Department',
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      birthDate: json['birthday'] ?? '', 
    );
  }
}