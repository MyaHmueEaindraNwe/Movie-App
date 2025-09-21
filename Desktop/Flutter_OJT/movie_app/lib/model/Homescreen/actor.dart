// class Actor {
//   final int id;
//   final String name;
//   final String profilePath;
//   final String knownFor;
//   final String biography;

//   Actor({
//     required this.id,
//     required this.name,
//     required this.profilePath,
//     required this.knownFor,
//     required this.biography,
//   });

//   factory Actor.fromJson(Map<String, dynamic> json) {
//     return Actor(
//       id: json['id'],
//       name: json['name'],
//       profilePath: json['profile_path'] ?? '',
//       knownFor: json['known_for_department'] ?? 'Not Available',
//       biography: json['biography'] ?? 'No biography available.',
//     );
//   }
// }

import 'package:equatable/equatable.dart';

class Actor extends Equatable {
  final int id;
  final String name;
  final String profilePath;
  final String knownFor;
  final String biography;

  const Actor({
    required this.id,
    required this.name,
    required this.profilePath,
    required this.knownFor,
    required this.biography,
  });

  @override
  List<Object?> get props => [id, name, profilePath, knownFor, biography];

  factory Actor.fromJson(Map<String, dynamic> json) {
    return Actor(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      profilePath: json['profile_path'] ?? '',
      knownFor: json['known_for_department'] ?? 'Unknown',
      biography: json['biography'] ?? 'No biography available.',
    );
  }
}
