import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'game/hud.dart';
import 'game/subway_game.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GamePage(),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late SubwayGame _game;

  @override
  void initState() {
    super.initState();
    _game = SubwayGame();
  }

  void restartGame() {
    setState(() {
      _game = SubwayGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(
        game: _game,
        overlayBuilderMap: {
          'gameOver': (context, game) => GameOver(onRestart: restartGame),
          'hud': (context, game) {
            final g = game as SubwayGame;
            return Hud(
              score: g.scoreNotifier,
              coins: g.coinNotifier,
            );
          },
        },
        initialActiveOverlays: const ['hud'],
      ),
    );
  }
}

class GameOver extends StatelessWidget {
  final VoidCallback onRestart;

  const GameOver({super.key, required this.onRestart});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(24),
        color: Colors.black54,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "GAME OVER",
              style: TextStyle(color: Colors.white, fontSize: 32),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onRestart,
              child: const Text("RESTART"),
            )
          ],
        ),
      ),
    );
  }
}
