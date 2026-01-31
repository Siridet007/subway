import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'subway_game.dart';

class Obstacle extends SpriteComponent with HasGameRef<SubwayGame> {
  final double speed;

  Obstacle(this.speed);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('barrier.png');
    size = Vector2(70, 70); // LOW obstacle
    anchor = Anchor.center;

    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    position.y += speed * dt;

    if (position.y > gameRef.size.y + 100) {
      removeFromParent();
    }
  }
}
