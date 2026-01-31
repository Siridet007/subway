import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame/timer.dart';
import 'package:flutter/material.dart';
import 'package:subway/game/player.dart';
import 'package:subway/game/power_up.dart';

import 'background.dart';
import 'coin.dart';
import 'high_obstacle.dart';
import 'obstacle.dart';

class SubwayGame extends FlameGame with HasCollisionDetection, PanDetector {
  final Player player = Player();
  double speed = 350;
  late Timer spawnTimer;

  static const lanes = [-120.0, 0.0, 120.0];

  late Timer coinTimer;

  final ValueNotifier<double> scoreNotifier = ValueNotifier(0);
  final ValueNotifier<int> coinNotifier = ValueNotifier(0);
  bool magnetActive = false;
  bool shieldActive = false;
  bool shieldCooldown = false;
  bool doubleScoreActive = false;

  Timer? magnetTimer;
  Timer? doubleScoreTimer;

  late Timer powerUpTimer;

  @override
  Future<void> onLoad() async {
    add(GameBackground());
    add(player);
   // add(RectangleHitbox());

    spawnTimer = Timer(1.2, repeat: true, onTick: spawnObstacle)..start();
    coinTimer = Timer(0.8, repeat: true, onTick: spawnCoin)..start();
    powerUpTimer = Timer(1.5, repeat: true, onTick: spawnPowerUp)..start();
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);

    player.position = Vector2(
      size.x / 2,
      size.y - 150,
    );
  }

  void spawnPowerUp() {
    final lane = Random().nextInt(3);
    final type = PowerUpType.values[Random().nextInt(3)];

    add(
      PowerUp(type, speed)
        ..position = Vector2(
          size.x / 2 + lanes[lane],
          -100,
        ),
    );
  }

  void activatePowerUp(PowerUpType type) {
    switch (type) {
      case PowerUpType.magnet:
        magnetActive = true;
        magnetTimer?.stop();
        magnetTimer = Timer(5, onTick: () {
          magnetActive = false;
        })
          ..start();
        break;

      case PowerUpType.shield:
        shieldActive = true;
        break;

      case PowerUpType.doubleScore:
        doubleScoreActive = true;
        doubleScoreTimer?.stop();
        doubleScoreTimer = Timer(6, onTick: () {
          doubleScoreActive = false;
        })
          ..start();
        break;
    }
  }

  void spawnCoin() {
    final lane = Random().nextInt(3);

    add(
      Coin(speed)
        ..position = Vector2(
          size.x / 2 + lanes[lane],
          -80,
        ),
    );
  }

  void spawnObstacle() {
    final lane = Random().nextInt(3);
    final isHigh = Random().nextBool();

    add(
      isHigh ? HighObstacle(speed) : Obstacle(speed)
        ..position = Vector2(
          size.x / 2 + lanes[lane],
          -120,
        ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    spawnTimer.update(dt);
    coinTimer.update(dt);
    powerUpTimer.update(dt); // ✅ THIS LINE

    magnetTimer?.update(dt);
    doubleScoreTimer?.update(dt);

    final multiplier = doubleScoreActive ? 2 : 1;
    scoreNotifier.value += dt * speed * 0.05 * multiplier;
  }

  void collectCoin() {
    coinNotifier.value++;
    scoreNotifier.value += 50;
  }

  @override
  void onPanUpdate(DragUpdateInfo info) {
    final dx = info.delta.global.x;
    final dy = info.delta.global.y;

    if (dx > 20) {
      player.moveRight();
    } else if (dx < -20) {
      player.moveLeft();
    }

    if (dy < -25) {
      player.jump();
    } else if (dy > 25) {
      player.slide();
    }
  }

  void gameOver() {
    pauseEngine();
    overlays.add('gameOver');
  }
}
