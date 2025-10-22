class Movie {
  final String id;
  final String title;
  final String imageUrl;
  final List<String> genres;
  final double rating;

  Movie({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.genres,
    required this.rating,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? '',
      title: json['primaryTitle'] ?? '',
      imageUrl: json['primaryImage']?['url'] ?? '',
      genres: List<String>.from(json['genres'] ?? []),
      rating: (json['rating']?['aggregateRating'] ?? 0).toDouble(),
    );
  }
}
