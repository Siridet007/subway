import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flame/effects.dart';
import 'coin.dart';
import 'high_obstacle.dart';
import 'power_up.dart';
import 'subway_game.dart';
import 'obstacle.dart';

class Player extends SpriteComponent
    with HasGameRef<SubwayGame>, CollisionCallbacks {
  int currentLane = 1;
  static const lanes = [-120.0, 0.0, 120.0];

  bool isJumping = false;
  bool isSliding = false;

  late RectangleHitbox hitbox;

  final double normalHeight = 90;
  final double slideHeight = 45;

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('player.png');
    size = Vector2(60, normalHeight);
    anchor = Anchor.center;

    hitbox = RectangleHitbox();
    add(hitbox);
  }

  @override
  void update(double dt) {
    super.update(dt);

    final targetX = gameRef.size.x / 2 + lanes[currentLane];
    position.x = lerpDouble(position.x, targetX, 0.15)!;
  }

  void moveLeft() {
    if (currentLane > 0) currentLane--;
  }

  void moveRight() {
    if (currentLane < 2) currentLane++;
  }

  // 🦘 JUMP
  void jump() {
    if (isJumping || isSliding) return;

    isJumping = true;
    hitbox.collisionType = CollisionType.inactive;

    add(
      MoveEffect.by(
        Vector2(0, -220),
        EffectController(
          duration: 0.35,
          reverseDuration: 0.35,
        ),
        onComplete: () {
          hitbox.collisionType = CollisionType.active;
          isJumping = false;
        },
      ),
    );
  }

  // 🧎 SLIDE (NEW)
  void slide() {
    if (isSliding || isJumping) return;

    isSliding = true;

    // Reduce hitbox height
    size.y = slideHeight;
    hitbox.size.y = slideHeight;

    Future.delayed(const Duration(milliseconds: 600), () {
      size.y = normalHeight;
      hitbox.size.y = normalHeight;
      isSliding = false;
    });
  }

  @override
  void onCollision(
    Set<Vector2> points,
    PositionComponent other,
  ) {
    // ✅ COINS (FIRST)
    if (other is Coin) {
      other.removeFromParent();
      gameRef.collectCoin();
      return;
    }

    // ✅ POWER UPS (SECOND)
    if (other is PowerUp) {
      other.removeFromParent();
      gameRef.activatePowerUp(other.type);
      return;
    }

    // 🚧 OBSTACLES (LAST)
    if (other is Obstacle || other is HighObstacle) {
      // 🛡 SHIELD LOGIC
      if (gameRef.shieldActive && !gameRef.shieldCooldown) {
        gameRef.shieldActive = false;
        gameRef.shieldCooldown = true;

        other.removeFromParent(); // 🔥 MUST REMOVE

        Timer(
          0.3,
          onTick: () {
            gameRef.shieldCooldown = false;
          },
        )..start();

        return; // ❗ ONLY HERE
      }

      // 💀 NO SHIELD → GAME OVER
      gameRef.gameOver();
    }
  }
}
