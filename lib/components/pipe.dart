import 'dart:ui';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

class Pipe extends PositionComponent {
  late Sprite _pipeSprite;
  final bool isFlip;

  Pipe({required this.isFlip, required super.position}) : super(priority: 2);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _pipeSprite = await Sprite.load('pipe.png');
    anchor = Anchor.topCenter;

    final ratio = _pipeSprite.srcSize.y / _pipeSprite.srcSize.x;
    final width = 80.0;
    final height = width * ratio;
    size = Vector2(width, height);

    if (isFlip) {
      flipVertically();
    }

    add(RectangleHitbox(collisionType: CollisionType.active));
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    _pipeSprite.render(canvas, position: Vector2.zero(), size: size);
  }
}
