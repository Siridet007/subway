import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'subway_game.dart';

class HighObstacle extends SpriteComponent with HasGameRef<SubwayGame> {
  final double speed;

  HighObstacle(this.speed);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('barrier.png');
    size = Vector2(90, 160); // HIGH obstacle
    anchor = Anchor.center;

    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    position.y += speed * dt;

    if (position.y > gameRef.size.y + 120) {
      removeFromParent();
    }
  }
}
