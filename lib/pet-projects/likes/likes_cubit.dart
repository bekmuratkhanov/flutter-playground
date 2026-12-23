import 'package:flutter_bloc/flutter_bloc.dart';

import 'likes_repository.dart';
import 'likes_state.dart';

class LikesCubit extends Cubit<LikesState> {
  LikesCubit(this._repository) : super(const LikesLoading());

  final LikesRepository _repository;
  final _inFlight = <int>{};

  Future<void> load() async {
    if (_inFlight.isNotEmpty) return;
    emit(const LikesLoading());
    try {
      final posts = await _repository.fetchPosts();
      if (isClosed) return;
      emit(
        posts.isEmpty
            ? const LikesEmpty()
            : LikesLoaded([
                for (final p in posts)
                  LikeItem(confirmed: p, desiredLiked: p.liked),
              ]),
      );
    } catch (_) {
      if (!isClosed) emit(const LikesError());
    }
  }

  Future<void> toggle(int postId) async {
    final item = _find(postId);
    if (item == null) return;

    _replace(
      LikeItem(confirmed: item.confirmed, desiredLiked: !item.desiredLiked),
    );

    if (!_inFlight.add(postId)) return;

    try {
      while (!isClosed && _find(postId)!.pending) {
        final target = _find(postId)!.desiredLiked;
        try {
          await _repository.setLiked(postId, target);
          if (isClosed) return;
          final current = _find(postId)!;
          _replace(
            LikeItem(
              confirmed: current.confirmed.withLiked(target),
              desiredLiked: current.desiredLiked,
            ),
          );
        } catch (_) {
          if (isClosed) return;
          final current = _find(postId)!;
          final rollback = current.pending;
          _replace(
            LikeItem(
              confirmed: current.confirmed,
              desiredLiked: current.confirmed.liked,
            ),
            failed: rollback,
          );
        }
      }
    } finally {
      _inFlight.remove(postId);
    }
  }

  LikeItem? _find(int postId) {
    final current = state;
    if (current is! LikesLoaded) return null;
    for (final item in current.items) {
      if (item.confirmed.id == postId) return item;
    }
    return null;
  }

  void _replace(LikeItem updated, {bool failed = false}) {
    final current = state as LikesLoaded;
    emit(
      LikesLoaded([
        for (final item in current.items)
          item.confirmed.id == updated.confirmed.id ? updated : item,
      ], failureCount: current.failureCount + (failed ? 1 : 0)),
    );
  }
}
