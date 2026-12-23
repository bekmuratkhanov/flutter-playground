import 'post.dart';

abstract interface class LikesRepository {
  Future<List<Post>> fetchPosts();

  Future<void> setLiked(int postId, bool liked);
}

class FakeLikesRepository implements LikesRepository {
  bool shouldFail = false;

  final _posts = <Post>[
    const Post(id: 1, title: 'Мой первый экран на Flutter', likes: 12),
    const Post(id: 2, title: 'Разобрался с Cubit', likes: 7),
    const Post(id: 3, title: 'Почему sealed-классы удобны', likes: 21),
  ];

  Future<void> _network() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (shouldFail) throw Exception('Сервер недоступен');
  }

  @override
  Future<List<Post>> fetchPosts() async {
    await _network();
    return List.of(_posts);
  }

  @override
  Future<void> setLiked(int postId, bool liked) async {
    await _network();
    final i = _posts.indexWhere((p) => p.id == postId);
    _posts[i] = _posts[i].withLiked(liked);
  }
}
