// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:flappy_bird/bloc/cubit/game_state.dart';

class GameCubit extends Cubit<GameState> {
  GameCubit() : super(const GameState());

  void startPlaying() {
    emit(state.copyWith(gameStatus: GameStatus.playing, currentScore: 0));
  }

  void resetToStart() {
    emit(const GameState(gameStatus: GameStatus.none, currentScore: 0));
  }

  void increaseScore() {
    emit(state.copyWith(currentScore: state.currentScore + 1));
  }

  void gameOver() {
    emit(state.copyWith(gameStatus: GameStatus.gameOver));
  }

  void pausedGame() {
    emit(state.copyWith(gameStatus: GameStatus.paused));
  }

  void resumeGame() {
    emit(state.copyWith(gameStatus: GameStatus.playing));
  }
}
