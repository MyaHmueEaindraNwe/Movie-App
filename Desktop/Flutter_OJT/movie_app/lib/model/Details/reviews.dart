class MovieReview {
  final String author;
  final String content;
  final String avatarPath; 
  final double rating;     

  MovieReview({
    required this.author,
    required this.content,
    required this.avatarPath,
    required this.rating,
  });

  factory MovieReview.fromJson(Map<String, dynamic> json) {
    return MovieReview(
      author: json['author'] ?? 'Anonymous',
      content: json['content'] ?? 'No content available',
      avatarPath: json['author_details'] != null ? json['author_details']['avatar_path'] ?? '' : '',
      rating: json['author_details'] != null ? (json['author_details']['rating'] ?? 0).toDouble() : 0.0,  
    );
  }
}