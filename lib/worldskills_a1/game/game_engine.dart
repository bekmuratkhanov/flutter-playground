import 'dart:math';

import '../models/dessert_item.dart';
import '../models/game_result.dart';

/// One falling object. Coordinates are normalized (0..1) so the logic does not
/// depend on the phone screen size. [y] = 0 is the top, [y] = 1 is the ground.
class FallingItem {
  FallingItem({required this.type, required this.x, this.y = 0});

  final DessertItem type;
  final double x;
  double y;
}

/// Pure game rules and state for "French dessert collector".
class GameEngine {
  GameEngine({Random? random}) : _random = random ?? Random();

  static const int initialHp = 3;
  static const int initialTimeSeconds = 30;
  static const int speedScoreStep = 100;
  static const int hpScoreStep = 50;

  static const double playerWidth = 0.18;
  static const double playerCatchTop = 0.84;
  static const double groundY = 1.0;
  static const double baseFallSpeed = 0.32;
  static const double speedStep = 0.08;
  static const double spawnInterval = 0.85;

  final Random _random;

  int score = 0;
  int hp = initialHp;
  double remainingSeconds = initialTimeSeconds.toDouble();
  int speedLevel = 0;
  bool isGameOver = false;
  double playerX = 0.5;
  final List<FallingItem> items = <FallingItem>[];

  final Map<DessertItem, int> caughtCounts = <DessertItem, int>{
    for (final item in DessertItem.values) item: 0,
  };

  int _nextSpeedScore = speedScoreStep;
  int _nextHpScore = hpScoreStep;
  double _spawnTimer = 0.2;

  /// Speed in screen-heights per second. Grows every 100 score points.
  double get fallSpeed => baseFallSpeed + speedLevel * speedStep;

  void movePlayer(double x) {
    playerX = x.clamp(playerWidth / 2, 1 - playerWidth / 2);
  }

  /// Moves the player according to the phone's lateral acceleration (m/s^2).
  void applyTilt(double accelerationX, double dt) {
    movePlayer(playerX + accelerationX * 0.09 * dt);
  }

  void spawnItem({DessertItem? forcedType, double? forcedX}) {
    final type = forcedType ?? _pickRandomType();
    final x = forcedX ?? (_random.nextDouble() * 0.84 + 0.08);
    items.add(FallingItem(type: type, x: x));
  }

  void update(double dt) {
    if (isGameOver) return;
    dt = dt.clamp(0.0, 0.05);

    remainingSeconds -= dt;
    if (remainingSeconds <= 0) {
      remainingSeconds = 0;
      _finish();
      return;
    }

    _spawnTimer -= dt;
    if (_spawnTimer <= 0) {
      spawnItem();
      _spawnTimer += spawnInterval;
    }

    for (var i = items.length - 1; i >= 0; i--) {
      final item = items[i];
      item.y += fallSpeed * dt;

      final caught = item.y >= playerCatchTop &&
          item.y <= 0.99 &&
          (item.x - playerX).abs() <= playerWidth / 2 + 0.03;
      if (caught) {
        items.removeAt(i);
        applyCatch(item.type);
        if (isGameOver) return;
        continue;
      }

      if (item.y > groundY) {
        items.removeAt(i);
        applyMiss();
        if (isGameOver) return;
      }
    }
  }

  void applyCatch(DessertItem type) {
    score += type.score;
    hp += type.hpDelta;
    remainingSeconds += type.timeBonus;
    caughtCounts[type] = (caughtCounts[type] ?? 0) + 1;

    // Milestones are monotonic: every next +100 score raises the speed and
    // every next +50 score grants +1 HP.
    while (score >= _nextSpeedScore) {
      speedLevel++;
      _nextSpeedScore += speedScoreStep;
    }
    while (score >= _nextHpScore) {
      hp++;
      _nextHpScore += hpScoreStep;
    }

    if (hp <= 0) _finish();
  }

  void applyMiss() {
    hp -= 1;
    if (hp <= 0) _finish();
  }

  void _finish() {
    hp = max(0, hp);
    isGameOver = true;
    items.clear();
  }

  GameResult toResult(String playerName) => GameResult(
        playerName: playerName,
        score: score,
        remainingSeconds: remainingSeconds,
        caughtCounts: Map<DessertItem, int>.from(caughtCounts),
        playedAt: DateTime.now(),
      );

  DessertItem _pickRandomType() {
    final r = _random.nextDouble();
    if (r < 0.28) return DessertItem.baguette;
    if (r < 0.52) return DessertItem.macaron;
    if (r < 0.66) return DessertItem.puff;
    if (r < 0.84) return DessertItem.fishbone;
    return DessertItem.bone;
  }
}
