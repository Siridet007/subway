import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'subway_game.dart';

enum PowerUpType { magnet, shield, doubleScore }

class PowerUp extends SpriteComponent
    with HasGameRef<SubwayGame>, CollisionCallbacks {
  final PowerUpType type;
  final double speed;

  PowerUp(this.type, this.speed);

  @override
  Future<void> onLoad() async {
    String imagePath;

    if (type == PowerUpType.magnet) {
      imagePath = 'magnet.png';
    } else if (type == PowerUpType.shield) {
      imagePath = 'shield.png';
    } else {
      imagePath = 'double.png';
    }

    sprite = await gameRef.loadSprite(imagePath);

    size = Vector2(45, 45);
    anchor = Anchor.center;
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    position.y += speed * dt;

    if (position.y > gameRef.size.y + 60) {
      removeFromParent();
    }
  }
}
