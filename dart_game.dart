class DartHit {
  final int score;
  final int multiplier;
  final String label;

  DartHit(this.score, this.multiplier, this.label);

  int get totalScore => score * multiplier;
}

class Player {
  final String name;
  int points;
  List<List<DartHit>> rounds = [];

  Player({required this.name, this.points = 501});
}

class DartGame {
  List<Player> players;
  int currentPlayerIndex = 0;
  List<DartHit> currentRoundDarts = [];
  bool isGameOver = false;
  String? winner;

  DartGame({required List<String> playerNames})
      : players = playerNames.map((name) => Player(name: name)).toList();

  Player get currentPlayer => players[currentPlayerIndex];

  void addDart(DartHit hit) {
    if (isGameOver) return;

    int remaining = currentPlayer.points - hit.totalScore;

    // Überworfen-Regel (Bust)
    if (remaining < 0 || remaining == 1) {
      // Runde beenden, Punkte bleiben gleich
      finishRound(isBust: true);
      return;
    }

    // Sieg-Bedingung (Muss mit Double beendet werden - optional, hier einfach 0)
    if (remaining == 0) {
      currentPlayer.points = 0;
      currentRoundDarts.add(hit);
      isGameOver = true;
      winner = currentPlayer.name;
      return;
    }

    currentPlayer.points = remaining;
    currentRoundDarts.add(hit);

    if (currentRoundDarts.length == 3) {
      finishRound();
    }
  }

  void finishRound({bool isBust = false}) {
    if (isBust) {
      // Punkte zurücksetzen auf Stand vor der Runde
      int roundTotal = 0;
      for (var dart in currentRoundDarts) {
        roundTotal += dart.totalScore;
      }
      currentPlayer.points += roundTotal;
    }

    currentPlayer.rounds.add(List.from(currentRoundDarts));
    currentRoundDarts.clear();
    
    if (!isGameOver) {
      nextPlayer();
    }
  }

  void nextPlayer() {
    currentPlayerIndex = (currentPlayerIndex + 1) % players.length;
  }

  void undoLastDart() {
    if (currentRoundDarts.isNotEmpty) {
      DartHit last = currentRoundDarts.removeLast();
      currentPlayer.points += last.totalScore;
    }
  }
}
