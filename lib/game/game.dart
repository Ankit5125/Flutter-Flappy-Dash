import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flappy_bird/bloc/cubit/game_cubit.dart';
import 'package:flappy_bird/bloc/cubit/game_state.dart';
import 'package:flappy_bird/components/dash.dart';
import 'package:flappy_bird/components/pipe_pair.dart';
import 'package:flappy_bird/world/backgroundParallax/backgroundParallax.dart';
import 'package:flappy_bird/world/world.dart';

class FlappyBirdGame extends FlameGame<FlappyBirdWorld>
    with HasCollisionDetection {
  FlappyBirdGame(this.gameCubit) : super(world: FlappyBirdWorld());

  final GameCubit gameCubit;
}

class FlappyBirdRootComponent extends Component
    with
        TapCallbacks,
        HasGameReference<FlappyBirdGame>,
        FlameBlocReader<GameCubit, GameState> {
  late final Dash dash;
  final Vector2 gravity = Vector2(0, 1400);
  Vector2 velocity = Vector2.zero();
  final jumpForce = Vector2(0, -450);
  final double pipeDistance = 300;
  late TextComponent _scoreText;
  late PipePair _lastPipe;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    // debugMode = true;
    dash = Dash();

    dash.position = Vector2(0, 0);
    dash.size = Vector2.all(80);
    dash.anchor = Anchor.center;

    add(BackgroundParallaxComponent());
    add(dash);

    generatePipes(fromX: pipeDistance);
    game.camera.viewfinder.add(
      _scoreText = TextComponent(
        text: bloc.state.currentScore.toString(),
        position: Vector2(0, -(game.size.y / 2)),
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (bloc.state.gameStatus != GameStatus.playing) return;
    velocity += gravity * dt;
    dash.position.y += velocity.y * dt;

    if (dash.position.y > game.size.y / 2 ||
        dash.position.y < -game.size.y / 2) {
      bloc.gameOver();
    }

    if (dash.x >= _lastPipe.x) {
      generatePipes(fromX: pipeDistance);
      removePipes();
    }

    _scoreText.text = bloc.state.currentScore.toString();
  }

  @override
  bool containsLocalPoint(Vector2 point) => true;

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    if (bloc.state.gameStatus == GameStatus.playing) {
      jump();
    } else if (bloc.state.gameStatus == GameStatus.none) {
      _checkToStart();
      jump();
    }
  }

  void _checkToStart() {
    if (bloc.state.gameStatus == GameStatus.none) {
      bloc.startPlaying();
    }
  }

  void jump() {
    velocity = jumpForce;
  }

  void resetGame() {
    dash.position = Vector2(0, 0);
    velocity = Vector2.zero();
    removeAllPipes();
    generatePipes(fromX: pipeDistance);
    bloc.resetToStart();
  }

  void generatePipes({
    int count = 5,
    double fromX = 0,
    double distance = 320.0,
  }) {
    for (var i = 0; i < count; i++) {
      const area = 700;
      double y = (Random().nextDouble() * area) - (area / 2);
      add(_lastPipe = PipePair(position: Vector2(fromX + i * distance, y)));
    }
  }

  void removePipes() {
    final pipes = children.whereType<PipePair>();
    final shouldBeRemoved = max(pipes.length - 5, 0);
    pipes.take(shouldBeRemoved).forEach((pipe) {
      pipe.removeFromParent();
    });
  }

  void removeAllPipes() {
    final pipes = children.whereType<PipePair>().toList();
    for (final pipe in pipes) {
      pipe.removeFromParent();
    }
  }
}
