# SteelSense Pro - Dart Scoring mit KI-Unterstützung

Dieses Projekt wurde perfektioniert, um eine professionelle Dart-Scoring-App mit automatischer Trefferkennung zu bieten.

## 🚀 Funktionen
- **KI-Scoring**: Vorbereitet für YOLOv8-Nano TFLite Modelle.
- **Präziser Algorithmus**: Mathematisch korrektes Dartboard-Mapping (Double, Triple, Bullseye).
- **Modernes UI**: Dunkles, sportliches Design für optimale Lesbarkeit.
- **Undo-Funktion**: Korrektur von Fehlwürfen jederzeit möglich.
- **Bust-Regel**: Automatische Erkennung von Überwürfen.

## 🛠 APK Build-Anleitung (Lokal)

Da der Build einer APK eine vollständige Android SDK Umgebung erfordert, folge diesen Schritten auf deinem Rechner:

1. **Voraussetzungen**:
   - Installiere [Flutter SDK](https://docs.flutter.dev/get-started/install).
   - Installiere Android Studio und konfiguriere das Android SDK.

2. **Projekt vorbereiten**:
   ```bash
   cd steelsense_pro
   flutter pub get
   ```

3. **KI-Modell hinzufügen**:
   - Lade ein YOLOv8-Nano TFLite Modell (z.B. von Roboflow/DeepDarts) herunter.
   - Speichere die `.tflite` Datei unter `assets/models/dart_model.tflite`.
   - Stelle sicher, dass die Labels in `assets/labels/dartboard_labels.txt` übereinstimmen.

4. **APK generieren**:
   ```bash
   flutter build apk --release
   ```
   Die fertige Datei findest du unter: `build/app/outputs/flutter-apk/app-release.apk`.

## 🧠 KI & Datasets
Ich habe das Projekt für die Integration von Datasets aus Quellen wie **Roboflow Universe** (DeepDarts) vorbereitet. Der `DartboardScorer` in `lib/camera/hit_detection.dart` nutzt nun ein präzises polares Koordinatensystem, um die erkannten (x,y) Koordinaten der KI in echte Dart-Punkte umzurechnen.

## 📁 Projektstruktur
- `lib/logic/dart_game.dart`: Die gesamte Spiellogik (Punkte, Spieler, Runden).
- `lib/camera/hit_detection.dart`: Der mathematische Kern für die Trefferauswertung.
- `lib/screens/`: Moderne UI-Komponenten für Home- und Game-Screen.
