import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/worldskills_a1/game/game_engine.dart';
import 'package:mobile/worldskills_a1/models/dessert_item.dart';
import 'package:mobile/worldskills_a1/models/game_result.dart';

void main() {
  group('GameEngine rules', () {
    test('starts with 3 HP, 30 seconds and 0 score', () {
      final engine = GameEngine(random: Random(1));
      expect(engine.hp, 3);
      expect(engine.remainingSeconds, 30);
      expect(engine.score, 0);
      expect(engine.speedLevel, 0);
      expect(engine.isGameOver, false);
    });

    test('item scores, HP and time bonuses', () {
      final engine = GameEngine(random: Random(2));

      engine.applyCatch(DessertItem.baguette);
      expect(engine.score, 10);

      engine.applyCatch(DessertItem.macaron);
      expect(engine.score, 30);

      engine.applyCatch(DessertItem.puff);
      expect(engine.score, 60);
      expect(engine.remainingSeconds, 60);

      engine.applyCatch(DessertItem.fishbone);
      expect(engine.score, 40);
      expect(engine.hp, 3); // 4 - 1 from fishbone (+1 HP came from the 50-point milestone)

      engine.applyCatch(DessertItem.bone);
      expect(engine.score, 30);
      expect(engine.hp, 3);
    });

    test('every +100 score increases fall speed', () {
      final engine = GameEngine(random: Random(3));
      final baseSpeed = engine.fallSpeed;

      for (var i = 0; i < 10; i++) {
        engine.applyCatch(DessertItem.baguette); // 10 points each
      }
      expect(engine.score, 100);
      expect(engine.speedLevel, 1);
      expect(engine.fallSpeed, greaterThan(baseSpeed));

      for (var i = 0; i < 10; i++) {
        engine.applyCatch(DessertItem.baguette);
      }
      expect(engine.score, 200);
      expect(engine.speedLevel, 2);
    });

    test('every +50 score grants 1 HP', () {
      final engine = GameEngine(random: Random(4));
      engine.hp = 1;
      engine.applyCatch(DessertItem.puff); // +30
      expect(engine.hp, 1);
      engine.applyCatch(DessertItem.macaron); // +20 -> 50 total
      expect(engine.hp, 2);
      engine.applyCatch(DessertItem.puff); // +30 -> 80, still no new 50
      expect(engine.hp, 2);
      engine.applyCatch(DessertItem.macaron); // +20 -> 100
      expect(engine.hp, 3);
    });

    test('missed items and expired time cost HP / end the game', () {
      final engine = GameEngine(random: Random(5));
      engine.applyMiss();
      expect(engine.hp, 2);
      engine.applyMiss();
      expect(engine.hp, 1);
      engine.applyMiss();
      expect(engine.hp, 0);
      expect(engine.isGameOver, true);

      final timed = GameEngine(random: Random(6))
        ..hp = 1000; // ignore item misses so we can test the timer alone
      for (var i = 0; i < 700; i++) {
        timed.items.clear(); // isolate the countdown from item effects
        timed.update(0.05);
      }
      expect(timed.remainingSeconds, 0);
      expect(timed.isGameOver, true);
    });

    test('caught items are counted in the result', () {
      final engine = GameEngine(random: Random(7));
      engine.applyCatch(DessertItem.baguette);
      engine.applyCatch(DessertItem.baguette);
      engine.applyCatch(DessertItem.puff);
      final result = engine.toResult('Ana');
      expect(result.playerName, 'Ana');
      expect(result.score, 50);
      expect(result.countOf(DessertItem.baguette), 2);
      expect(result.countOf(DessertItem.puff), 1);
      expect(result.countOf(DessertItem.bone), 0);
      expect(formatGameTime(30), '0:30');
    });
  });
}
