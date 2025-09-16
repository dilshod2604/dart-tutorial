void main() {
  final game = MineCraftGame(currentLavel: 0);
  game.playeryMove();
  game.playerBuild();
  game.playerDestroy();
  print(game.playerUp());
  print(game.playerUp());
  print(game.playerUp());
  print(game.playerDown());
  print(game.currentLavel);
}

class MineCraftGame {
  MineCraftGame({required this.currentLavel});
  int currentLavel;
  void playeryMove() {
    print("The Person is movig");
  }

  void playerBuild() {
    print("The Person is building");
  }
}

extension on MineCraftGame {
  void playerDestroy() {
    print("The person is destroying");
  }
}

extension on MineCraftGame {
  int playerDown() {
    return currentLavel > 0 ? currentLavel -= 1 : 0;
  }

  int playerUp() {
    return currentLavel += 1;
  }
}
