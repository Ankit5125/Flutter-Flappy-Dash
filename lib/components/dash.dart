import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flappy_bird/bloc/cubit/game_cubit.dart';
import 'package:flappy_bird/bloc/cubit/game_state.dart';
import 'package:flappy_bird/components/hidden_coin.dart';
import 'package:flappy_bird/components/pipe.dart';
import 'package:flappy_bird/game/game.dart';

class Dash extends SpriteComponent
    with
        CollisionCallbacks,
        HasGameReference<FlappyBirdGame>,
        FlameBlocReader<GameCubit, GameState> {
  Dash() : super(anchor: Anchor.center, priority: 10);

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('dash.png');
    add(
      CircleHitbox(
        radius: (size.x / 2) * 0.75,
        anchor: .center,
        position: size / 2 * 1.1,
      ),
    );
    super.onLoad();
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    if (other is HiddenCoin) {
      other.removeFromParent();
      bloc.increaseScore();
    } else if (other is Pipe) {
      if (bloc.state.gameStatus != GameStatus.gameOver) {
        bloc.gameOver();
      }
    }
    super.onCollision(intersectionPoints, other);
  }
}
