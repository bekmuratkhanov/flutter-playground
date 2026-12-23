import 'package:flutter/material.dart';

import '../models/game_result.dart';
import '../services/rankings_repository.dart';

class RankingsScreen extends StatefulWidget {
  const RankingsScreen({super.key});

  @override
  State<RankingsScreen> createState() => _RankingsScreenState();
}

class _RankingsScreenState extends State<RankingsScreen> {
  final _repository = RankingsRepository();
  late final Future<List<GameResult>> _results = _repository.load();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rankings')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                'Rankings',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    SizedBox(width: 36, child: Text('#')),
                    Expanded(child: Text('Name')),
                    SizedBox(width: 8),
                    Text('Time'),
                    SizedBox(width: 16),
                    SizedBox(width: 56, child: Text('Score', textAlign: TextAlign.right)),
                  ],
                ),
              ),
              const Divider(),
              Expanded(
                child: FutureBuilder<List<GameResult>>(
                  future: _results,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState != ConnectionState.done) {
                      return const Center(
                          child: CircularProgressIndicator());
                    }
                    final results = snapshot.data ?? <GameResult>[];
                    if (results.isEmpty) {
                      return const Center(
                        child: Text('No results yet. Play a game!'),
                      );
                    }
                    return ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final entry = results[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 36,
                                  child: Text(
                                    '${index + 1}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    entry.playerName,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(entry.formattedTime),
                                const SizedBox(width: 16),
                                SizedBox(
                                  width: 56,
                                  child: Text(
                                    '${entry.score}',
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/name',
                  (route) => false,
                ),
                child: const Text('Tap To Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
