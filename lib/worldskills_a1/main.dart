import 'package:flutter/material.dart';

import 'models/game_result.dart';
import 'screens/game_over_screen.dart';
import 'screens/game_screen.dart';
import 'screens/home_screen.dart';
import 'screens/player_name_screen.dart';
import 'screens/rankings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FrenchDessertCollectorApp());
}

class FrenchDessertCollectorApp extends StatelessWidget {
  const FrenchDessertCollectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'French dessert collector',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepOrange),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/name': (_) => const PlayerNameScreen(),
        '/game': (context) {
          final name = ModalRoute.of(context)!.settings.arguments as String;
          return GameScreen(playerName: name);
        },
        '/game_over': (context) {
          final result =
              ModalRoute.of(context)!.settings.arguments as GameResult;
          return GameOverScreen(result: result);
        },
        '/rankings': (_) => const RankingsScreen(),
      },
    );
  }
}
