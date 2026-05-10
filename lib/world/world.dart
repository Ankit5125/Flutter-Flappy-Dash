import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flappy_bird/bloc/cubit/game_cubit.dart';
import 'package:flappy_bird/bloc/cubit/game_state.dart';
import 'package:flappy_bird/game/game.dart';

class FlappyBirdWorld extends World with HasGameReference<FlappyBirdGame> {
  late final FlappyBirdRootComponent rootComponent;
  @override
  FutureOr<void> onLoad() {
    super.onLoad();
    add(
      FlameBlocProvider<GameCubit, GameState>(
        create: () => game.gameCubit,
        children: [rootComponent = FlappyBirdRootComponent()],
      ),
    );
  }
}
