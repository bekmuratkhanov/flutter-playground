class Post {
  const Post({
    required this.id,
    required this.title,
    required this.likes,
    this.liked = false,
  });

  final int id;
  final String title;
  final int likes;
  final bool liked;

  Post withLiked(bool value) {
    if (value == liked) return this;
    return Post(
      id: id,
      title: title,
      likes: likes + (value ? 1 : -1),
      liked: value,
    );
  }
}
