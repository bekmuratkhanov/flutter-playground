import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../game/game_engine.dart';
import '../models/game_result.dart';
import '../services/rankings_repository.dart';
import '../widgets/item_badge.dart';
import 'pause_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.playerName});

  final String playerName;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final _rankings = RankingsRepository();

  GameEngine _engine = GameEngine();
  Timer? _timer;
  StreamSubscription<AccelerometerEvent>? _sensorSub;
  DateTime _lastTick = DateTime.now();

  double _tiltX = 0;
  bool _isDragging = false;
  bool _isPaused = false;
  bool _resultSaved = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _listenToAccelerometer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _sensorSub?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _lastTick = DateTime.now();
    _timer = Timer.periodic(const Duration(milliseconds: 16), (_) {
      final now = DateTime.now();
      final dt = now.difference(_lastTick).inMicroseconds / 1000000.0;
      _lastTick = now;
      if (_isPaused || _engine.isGameOver) return;

      if (!_isDragging && _tiltX != 0) {
        _engine.applyTilt(_tiltX, dt);
      }
      _engine.update(dt);
      if (_engine.isGameOver) {
        _finishGame();
        return;
      }
      setState(() {});
    });
  }

  void _listenToAccelerometer() {
    try {
      _sensorSub = accelerometerEventStream().listen(
        (event) => _tiltX = event.x,
        onError: (_) => _tiltX = 0,
      );
    } catch (_) {
      // Accelerometer is unavailable (e.g. desktop); dragging still works.
    }
  }

  Future<void> _finishGame() async {
    _timer?.cancel();
    if (_resultSaved) return;
    _resultSaved = true;
    final GameResult result = _engine.toResult(widget.playerName);
    try {
      await _rankings.add(result);
    } catch (_) {
      // Still show the result even if local storage is unavailable.
    }
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/game_over', arguments: result);
  }

  void _movePlayer(double localDx, double width) {
    _engine.movePlayer(localDx / width);
    setState(() {});
  }

  void _pause() {
    setState(() => _isPaused = true);
  }

  void _resume() {
    _lastTick = DateTime.now();
    setState(() => _isPaused = false);
  }

  Future<void> _confirmRestart() async {
    final answer = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Restart?'),
        content: const Text('Do you want to reset the current game progress?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Restart'),
          ),
        ],
      ),
    );
    if (answer != true || !mounted) return;
    _engine = GameEngine();
    _resultSaved = false;
    _startTimer();
    setState(() => _isPaused = false);
  }

  Future<void> _confirmQuit() async {
    final answer = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Quit?'),
        content: const Text('Do you want to leave the game?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Quit'),
          ),
        ],
      ),
    );
    if (answer != true || !mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (!_isPaused) _pause();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFDF6EC),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final fieldTop = 64.0;
            final fieldHeight = (constraints.maxHeight - fieldTop).clamp(120.0, 2000.0);
            final playerWidth = width * GameEngine.playerWidth;

            return Stack(
              children: [
                GestureDetector(
                  onTapDown: (details) {
                    _isDragging = true;
                    _movePlayer(details.localPosition.dx, width);
                    _isDragging = false;
                  },
                  onPanDown: (details) {
                    _isDragging = true;
                    _movePlayer(details.localPosition.dx, width);
                  },
                  onPanUpdate: (details) {
                    _isDragging = true;
                    _movePlayer(details.localPosition.dx, width);
                  },
                  onPanEnd: (_) => _isDragging = false,
                  onPanCancel: () => _isDragging = false,
                  child: Container(
                    width: width,
                    height: constraints.maxHeight,
                    color: Colors.transparent,
                  ),
                ),
                IgnorePointer(
                  ignoring: true,
                  child: Stack(
                    children: [
                      // Ground line
                      Positioned(
                        left: 0,
                        right: 0,
                        top: fieldTop + fieldHeight - 4,
                        child: Container(height: 4, color: Colors.brown.shade400),
                      ),
                      // Falling items
                      for (final item in _engine.items)
                        Positioned(
                          left: item.x * width - 26,
                          top: fieldTop + item.y * fieldHeight - 26,
                          child: ItemBadge(type: item.type),
                        ),
                      // Player
                      Positioned(
                        left: _engine.playerX * width - playerWidth / 2,
                        top: fieldTop + GameEngine.playerCatchTop * fieldHeight - 8,
                        width: playerWidth,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('🧑‍🍳', style: TextStyle(fontSize: 42)),
                            Container(
                              height: 18,
                              decoration: BoxDecoration(
                                color: Colors.brown.shade600,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                '🧺',
                                style: TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // HUD
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(
                              '❤️' * _engine.hp,
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Score: ${_engine.score}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '⏱ ${formatGameTime(_engine.remainingSeconds)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            IconButton(
                              onPressed: _pause,
                              icon: const Icon(Icons.pause),
                              tooltip: 'Pause',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (_isPaused)
                  PauseScreen(
                    onContinue: _resume,
                    onRestart: _confirmRestart,
                    onQuit: _confirmQuit,
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
