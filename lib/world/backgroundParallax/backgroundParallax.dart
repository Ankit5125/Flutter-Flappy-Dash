import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/parallax.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flappy_bird/bloc/cubit/game_cubit.dart';
import 'package:flappy_bird/bloc/cubit/game_state.dart';
import 'package:flappy_bird/game/game.dart';

class BackgroundParallaxComponent extends ParallaxComponent<FlappyBirdGame>
    with FlameBlocReader<GameCubit, GameState> {
  @override
  Future<void> onLoad() async {
    await super.onLoad();
    anchor = .center;
    parallax = await game.loadParallax(
      [
        ParallaxImageData("bg/layer1.png"),
        ParallaxImageData("bg/layer2.png"),
        ParallaxImageData("bg/layer3.png"),
        ParallaxImageData("bg/layer4.png"),
        ParallaxImageData("bg/layer5.png"),
        ParallaxImageData("bg/layer6.png"),
        ParallaxImageData("bg/layer7.png"),
      ],
      baseVelocity: Vector2(20, 0),
      velocityMultiplierDelta: Vector2(1.25, 0),
    );
  }

  @override
  void update(double dt) {
    if (bloc.state.gameStatus == GameStatus.playing || bloc.state.gameStatus == GameStatus.none) {
      parallax?.baseVelocity = Vector2(20, 0);
    } else {
      parallax?.baseVelocity = Vector2.zero();
    }
    super.update(dt);
  }
}
