import 'package:equatable/equatable.dart';

class GameState extends Equatable {
  const GameState({this.currentScore = 0, this.gameStatus = GameStatus.none});

  final int currentScore;
  final GameStatus gameStatus;

  GameState copyWith({int? currentScore, GameStatus? gameStatus}) {
    return GameState(
      currentScore: currentScore ?? this.currentScore,
      gameStatus: gameStatus ?? this.gameStatus,
    );
  }

  @override
  List<Object?> get props => [currentScore, gameStatus];
}

enum GameStatus { none, playing, paused, gameOver }
