import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_result.dart';

/// Permanent, sorted-by-score history of games stored on the device.
class RankingsRepository {
  static const _storageKey = 'worldskills_a1_rankings';

  Future<List<GameResult>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_storageKey) ?? <String>[];
    final results = <GameResult>[];
    for (final entry in raw) {
      try {
        results.add(GameResult.fromJson(
          jsonDecode(entry) as Map<String, dynamic>,
        ));
      } catch (_) {
        // Skip corrupted entries so the rest of the history still loads.
      }
    }
    _sort(results);
    return results;
  }

  Future<List<GameResult>> add(GameResult result) async {
    final results = await load();
    results.add(result);
    _sort(results);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _storageKey,
      results.map((r) => jsonEncode(r.toJson())).toList(),
    );
    return results;
  }

  void _sort(List<GameResult> results) {
    results.sort((a, b) {
      final byScore = b.score.compareTo(a.score);
      if (byScore != 0) return byScore;
      final byTime = b.remainingSeconds.compareTo(a.remainingSeconds);
      if (byTime != 0) return byTime;
      return a.playedAt.compareTo(b.playedAt);
    });
  }
}
