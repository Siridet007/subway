import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'subway_game.dart';

class Coin extends SpriteComponent
    with HasGameRef<SubwayGame>, CollisionCallbacks {
  final double speed;

  Coin(this.speed);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('coin.png');
    size = Vector2(28, 28);
    anchor = Anchor.center;

    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (gameRef.magnetActive) {
      final Vector2 toPlayer = gameRef.player.position - position;

      final double distance = toPlayer.length;

      if (distance < 220) {
        position += toPlayer.normalized() * 450 * dt;
      } else {
        position.y += speed * dt;
      }
    } else {
      position.y += speed * dt;
    }

    if (position.y > gameRef.size.y + 50) {
      removeFromParent();
    }
  }
}
