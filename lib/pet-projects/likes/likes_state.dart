import 'post.dart';

class LikeItem {
  const LikeItem({required this.confirmed, required this.desiredLiked});

  final Post confirmed;
  final bool desiredLiked;

  bool get pending => desiredLiked != confirmed.liked;
  Post get visible => confirmed.withLiked(desiredLiked);
}

sealed class LikesState {
  const LikesState();
}

class LikesLoading extends LikesState {
  const LikesLoading();
}

class LikesEmpty extends LikesState {
  const LikesEmpty();
}

class LikesError extends LikesState {
  const LikesError();
}

class LikesLoaded extends LikesState {
  const LikesLoaded(this.items, {this.failureCount = 0});

  final List<LikeItem> items;
  final int failureCount;
}
