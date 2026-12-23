import 'package:flutter/material.dart';

/// Full-screen pause interface shown over the frozen game.
class PauseScreen extends StatelessWidget {
  const PauseScreen({
    super.key,
    required this.onContinue,
    required this.onRestart,
    required this.onQuit,
  });

  final VoidCallback onContinue;
  final VoidCallback onRestart;
  final VoidCallback onQuit;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      alignment: Alignment.center,
      child: Card(
        margin: const EdgeInsets.all(24),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Game pause',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              FilledButton(
                key: const ValueKey('pause_continue'),
                onPressed: onContinue,
                child: Image.asset(
                  'assets/images/play.png',
                  height: 32,
                  semanticLabel: 'Continue',
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                key: const ValueKey('pause_restart'),
                onPressed: onRestart,
                child: Image.asset(
                  'assets/images/restart.png',
                  height: 32,
                  semanticLabel: 'Restart',
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                key: const ValueKey('pause_quit'),
                onPressed: onQuit,
                child: Image.asset(
                  'assets/images/out.png',
                  height: 32,
                  semanticLabel: 'Quit',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
