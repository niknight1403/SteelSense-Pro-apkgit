import 'dart:math';

/// Repräsentiert ein Dartboard-Feld mit Wert und Multiplikator.
class DartHit {
  final int score;
  final int multiplier;
  final String label;

  DartHit(this.score, this.multiplier, this.label);

  int get totalScore => score * multiplier;

  @override
  String toString() => "$label ($totalScore)";
}

class DartboardScorer {
  // Standard-Dartboard-Radien (skaliert auf ein 400x400 Koordinatensystem)
  static const double centerX = 200.0;
  static const double centerY = 200.0;
  
  // Radien-Definitionen (skaliert auf 200px Radius für das gesamte Board)
  static const double doubleRingOuter = 170.0;
  static const double doubleRingInner = 162.0;
  static const double tripleRingOuter = 107.0;
  static const double tripleRingInner = 99.0;
  static const double bullseyeOuter = 16.0;
  static const double bullseyeInner = 6.35;

  // Die Zahlenfolge auf dem Dartboard im Uhrzeigersinn
  static const List<int> boardNumbers = [
    20, 1, 18, 4, 13, 6, 10, 15, 2, 17, 3, 19, 7, 16, 8, 11, 14, 9, 12, 5
  ];

  static DartHit detectScore(double x, double y) {
    double dx = x - centerX;
    double dy = y - centerY;
    double distance = sqrt(dx * dx + dy * dy);
    
    // Außerhalb des Boards
    if (distance > doubleRingOuter) {
      return DartHit(0, 0, "Miss");
    }

    // Bullseye-Check
    if (distance <= bullseyeInner) {
      return DartHit(25, 2, "Double Bull");
    }
    if (distance <= bullseyeOuter) {
      return DartHit(25, 1, "Bull");
    }

    // Winkelberechnung für die Segmente
    double angle = atan2(dy, dx) * 180 / pi;
    // Verschiebung, damit die 20 bei 0 Grad zentriert ist
    angle = (angle + 90 + 9) % 360; 
    if (angle < 0) angle += 360;

    int segmentIndex = (angle / 18).floor();
    if (segmentIndex >= 20) segmentIndex = 0;
    
    int baseScore = boardNumbers[segmentIndex];

    // Multiplikator bestimmen
    int multiplier = 1;
    String prefix = "";
    
    if (distance >= doubleRingInner && distance <= doubleRingOuter) {
      multiplier = 2;
      prefix = "D";
    } else if (distance >= tripleRingInner && distance <= tripleRingOuter) {
      multiplier = 3;
      prefix = "T";
    }

    return DartHit(baseScore, multiplier, "$prefix$baseScore");
  }
}
