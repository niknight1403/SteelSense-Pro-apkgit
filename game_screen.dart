import 'package:flutter/material.dart';
import '../logic/dart_game.dart';
import '../camera/hit_detection.dart';

class GameScreen extends StatefulWidget {
  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late DartGame game;

  @override
  void initState() {
    super.initState();
    game = DartGame(playerNames: ["Spieler 1", "Spieler 2"]);
  }

  void addHit(int baseScore, int multiplier, String label) {
    setState(() {
      game.addDart(DartHit(baseScore, multiplier, label));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("SteelSense Pro Live"),
        backgroundColor: Colors.grey[900],
        actions: [
          IconButton(
            icon: Icon(Icons.undo),
            onPressed: () => setState(() => game.undoLastDart()),
          )
        ],
      ),
      body: Column(
        children: [
          // Punktestand-Anzeige
          Container(
            padding: EdgeInsets.all(20),
            color: Colors.grey[900],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: game.players.map((p) {
                bool isCurrent = game.currentPlayer == p;
                return Column(
                  children: [
                    Text(
                      p.name,
                      style: TextStyle(
                        color: isCurrent ? Colors.green : Colors.white70,
                        fontSize: 18,
                        fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    Text(
                      p.points.toString(),
                      style: TextStyle(
                        color: isCurrent ? Colors.green : Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
          
          // Aktuelle Runde
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                bool hasDart = index < game.currentRoundDarts.length;
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 10),
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: hasDart ? Colors.green : Colors.grey[600]!,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      hasDart ? game.currentRoundDarts[index].label : "-",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                );
              }),
            ),
          ),

          Spacer(),

          // Schnelleingabe-Tastatur (für manuelles Scoring / Korrektur)
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _scoreButton(20, 3, "T20"),
                    _scoreButton(19, 3, "T19"),
                    _scoreButton(18, 3, "T18"),
                    _scoreButton(25, 2, "D-Bull"),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _scoreButton(20, 1, "20"),
                    _scoreButton(1, 1, "1"),
                    _scoreButton(5, 1, "5"),
                    _scoreButton(0, 0, "Miss"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _scoreButton(int score, int mult, String label) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[800],
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      ),
      onPressed: () => addHit(score, mult, label),
      child: Text(label, style: TextStyle(fontSize: 16)),
    );
  }
}
