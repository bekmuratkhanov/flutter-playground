import 'dessert_item.dart';

/// Result of one finished game. Also stored in the permanent rankings table.
class GameResult {
  const GameResult({
    required this.playerName,
    required this.score,
    required this.remainingSeconds,
    required this.caughtCounts,
    required this.playedAt,
  });

  final String playerName;
  final int score;
  final double remainingSeconds;
  final Map<DessertItem, int> caughtCounts;
  final DateTime playedAt;

  String get formattedTime => formatGameTime(remainingSeconds);

  int countOf(DessertItem item) => caughtCounts[item] ?? 0;

  Map<String, dynamic> toJson() => {
        'playerName': playerName,
        'score': score,
        'remainingSeconds': remainingSeconds,
        'caughtCounts': {
          for (final item in DessertItem.values) item.name: countOf(item),
        },
        'playedAt': playedAt.toIso8601String(),
      };

  factory GameResult.fromJson(Map<String, dynamic> json) {
    final rawCounts = json['caughtCounts'] as Map<String, dynamic>? ?? {};
    return GameResult(
      playerName: json['playerName'] as String? ?? 'Player',
      score: (json['score'] as num?)?.toInt() ?? 0,
      remainingSeconds: (json['remainingSeconds'] as num?)?.toDouble() ?? 0,
      caughtCounts: {
        for (final item in DessertItem.values)
          item: (rawCounts[item.name] as num?)?.toInt() ?? 0,
      },
      playedAt:
          DateTime.tryParse(json['playedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}

String formatGameTime(double seconds) {
  final total = seconds <= 0 ? 0 : seconds.ceil();
  final minutes = total ~/ 60;
  final secs = total % 60;
  return '$minutes:${secs.toString().padLeft(2, '0')}';
}
