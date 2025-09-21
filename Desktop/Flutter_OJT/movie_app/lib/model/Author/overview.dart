class Overview {
  final String biography;

  Overview({required this.biography});

  factory Overview.fromJson(Map<String, dynamic> json) {
    return Overview(
      biography: json['biography'] ?? 'No biography available',
    );
  }
}