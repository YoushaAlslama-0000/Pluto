class Comment {
  final String username;
  final String? userImageUrl;
  final String text;
  final double rating;

  Comment({
    required this.username,
    this.userImageUrl,
    required this.text,
    required this.rating,
  });
}
