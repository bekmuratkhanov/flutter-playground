import 'package:flutter/material.dart';

import '../models/dessert_item.dart';
import '../models/game_result.dart';
import '../widgets/item_badge.dart';

class GameOverScreen extends StatelessWidget {
  const GameOverScreen({super.key, required this.result});

  final GameResult result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Game over')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                'Game over',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text('Player: ${result.playerName}'),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text('Time: ${result.formattedTime}',
                      style: const TextStyle(fontSize: 18)),
                  Text('Total score: ${result.score}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      )),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: DessertItem.values.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final item = DessertItem.values[index];
                    final count = result.countOf(item);
                    return ListTile(
                      leading: ItemBadge(type: item, size: 40),
                      title: Text(item.label),
                      subtitle: Text(item.effectText),
                      trailing: SizedBox(
                        width: 110,
                        child: Text(
                          'x$count  (${count * item.score})',
                          textAlign: TextAlign.right,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.pushReplacementNamed(
                  context,
                  '/rankings',
                ),
                child: const Text('Next →'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
