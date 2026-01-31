import 'package:flame/components.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/material.dart';
import 'subway_game.dart';

class GameBackground extends ParallaxComponent {
  @override
  Future<void> onLoad() async {
    parallax = await game.loadParallax(
      [
        ParallaxImageData('sky.png'),
        ParallaxImageData('buildings.png'),
        ParallaxImageData('road.png',),
      ],
      baseVelocity: Vector2(0, 30),
      velocityMultiplierDelta: Vector2(0, 2.5),
      repeat: ImageRepeat.repeatY,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    // 🔥 access speed via game (cast if needed)
    final subwayGame = game as SubwayGame;
    parallax?.baseVelocity.y = subwayGame.speed * 0.15;
  }
}
