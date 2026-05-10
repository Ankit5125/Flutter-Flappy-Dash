import 'package:flame/components.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flappy_bird/bloc/cubit/game_cubit.dart';
import 'package:flappy_bird/bloc/cubit/game_state.dart';
import 'package:flappy_bird/components/hidden_coin.dart';
import 'package:flappy_bird/components/pipe.dart';

class PipePair extends PositionComponent
    with FlameBlocReader<GameCubit, GameState> {
  PipePair({required super.position, this.gap = 200});

  final double speed = 100;
  final double gap;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    addAll([
      Pipe(isFlip: true, position: Vector2(0, -(gap / 2))),
      Pipe(isFlip: false, position: Vector2(0, gap / 2)),
      HiddenCoin(position: Vector2.zero()),
    ]);
  }

  @override
  void update(double dt) {
    if (bloc.state.gameStatus == GameStatus.playing) {
      position.x -= speed * dt;
    }
    super.update(dt);
  }
}
