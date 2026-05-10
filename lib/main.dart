import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flappy_bird/bloc/cubit/game_cubit.dart';
import 'package:flappy_bird/bloc/cubit/game_state.dart';
import 'package:flappy_bird/game/game.dart';
import 'package:flappy_bird/ui/pause_menu.dart';
import 'package:flappy_bird/ui/game_over_menu.dart';
import 'package:flappy_bird/ui/start_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Flame.device.fullScreen();
  Flame.device.setPortrait();
  runApp(BlocProvider(create: (context) => GameCubit(), child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  late final FlappyBirdGame game;
  late final GameCubit gameCubit;
  @override
  void initState() {
    super.initState();
    gameCubit = BlocProvider.of<GameCubit>(context);
    game = FlappyBirdGame(gameCubit);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Stack(
          children: [
            SizedBox.expand(
              child: BlocListener<GameCubit, GameState>(
                listener: (context, state) {
                  switch (state.gameStatus) {
                    case GameStatus.playing:
                      game.overlays.remove('startMenu');
                      game.overlays.remove('pause');
                      game.overlays.remove('gameOver');
                      break;
                    case GameStatus.paused:
                      game.overlays.add('pause');
                      break;
                    case GameStatus.gameOver:
                      game.overlays.add('gameOver');
                      break;
                    case GameStatus.none:
                      game.overlays.add('startMenu');
                      game.overlays.remove('pause');
                      game.overlays.remove('gameOver');
                      break;
                  }
                },
                child: GameWidget<FlappyBirdGame>(
                  game: game,
                  overlayBuilderMap: {
                    'startMenu': (context, game) => const StartMenu(),
                    'pause': (context, game) => PauseMenu(game: game),
                    'gameOver': (context, game) => GameOverMenu(game: game),
                  },
                  initialActiveOverlays: const ['startMenu'],
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: BlocBuilder<GameCubit, GameState>(
                builder: (context, state) {
                  if (state.gameStatus == GameStatus.playing) {
                    return IconButton(
                      icon: const Icon(Icons.pause_circle_filled, color: Colors.white, size: 50),
                      onPressed: () {
                        context.read<GameCubit>().pausedGame();
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
