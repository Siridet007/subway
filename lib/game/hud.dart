import 'package:flutter/material.dart';

class Hud extends StatelessWidget {
  final ValueNotifier<double> score;
  final ValueNotifier<int> coins;

  const Hud({
    super.key,
    required this.score,
    required this.coins,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 🎯 SCORE (REAL TIME)
            ValueListenableBuilder<double>(
              valueListenable: score,
              builder: (_, value, __) {
                return Text(
                  "Score: ${value.toInt()}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),

            // 🪙 COINS (REAL TIME)
            ValueListenableBuilder<int>(
              valueListenable: coins,
              builder: (_, value, __) {
                return Text(
                  "🪙 $value",
                  style: const TextStyle(
                    color: Colors.yellow,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
