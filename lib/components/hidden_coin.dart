import 'dart:async';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

class HiddenCoin extends SpriteComponent {
  HiddenCoin({required super.position}) : super() {
    size = Vector2.all(24);
    anchor = Anchor.center;
  }

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    sprite = await Sprite.load('coin.png');
    size = Vector2(70, 50);

    add(CircleHitbox(collisionType: CollisionType.passive));
  }
}
