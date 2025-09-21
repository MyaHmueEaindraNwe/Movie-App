class Author {
  final int id;
  final String name;
  final String profilePath;
  final int gender;
  final String knownForDepartment;
  final double popularity;
  String? birthDate;

  Author({
    required this.id,
    required this.name,
    required this.profilePath,
    required this.gender,
    required this.knownForDepartment,
    required this.popularity,
    this.birthDate,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      profilePath: json['profile_path'] ?? '',
      gender: json['gender'] ?? 0,
      knownForDepartment: json['known_for_department'] ?? 'Unknown',
      popularity: (json['popularity'] ?? 0.0).toDouble(),
      birthDate: json['birthday'], 
    );
  }
}