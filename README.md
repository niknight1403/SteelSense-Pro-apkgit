# SteelSense Pro - Dart Scoring mit KI-Unterstützung

Eine professionelle Flutter-App für automatisches Dart-Scoring mit KI-gestützter Trefferkennung.

## 🎯 Features
- **Intelligentes Scoring**: Mathematisch präzises Dartboard-Mapping (Double, Triple, Bullseye)
- **Modernes UI**: Dunkles, sportliches Design mit flüssigen Übergängen
- **Undo-Funktion**: Korrektur von Fehlwürfen jederzeit möglich
- **Bust-Regel**: Automatische Erkennung von Überwürfen
- **KI-Ready**: Vorbereitet für YOLOv8-Nano TFLite Modelle

## 🚀 Schnellstart - APK mit GitHub Actions bauen

Die **einfachste Methode**, um die APK zu erhalten, ist die Nutzung von GitHub Actions. Du brauchst nichts lokal zu installieren!

### Anleitung:
1. Lese die Datei **`GITHUB_BUILD_SETUP.md`** (detaillierte Schritt-für-Schritt Anleitung)
2. Erstelle ein GitHub Repository
3. Lade diesen Code hoch
4. GitHub baut die APK automatisch für dich
5. Lade die fertige APK herunter und installiere sie

## 🛠 Alternative: Lokaler Build (mit Flutter)

Falls du Flutter lokal installieren möchtest:

```bash
# Abhängigkeiten installieren
flutter pub get

# APK bauen
flutter build apk --release
```

Die fertige APK findest du unter: `build/app/outputs/flutter-apk/app-release.apk`

## 📁 Projektstruktur
```
lib/
├── main.dart                 # App-Einstiegspunkt
├── logic/
│   └── dart_game.dart       # Spiellogik (Punkte, Runden, Spieler)
├── camera/
│   └── hit_detection.dart   # KI-Scoring-Algorithmus
└── screens/
    ├── home_screen.dart     # Startbildschirm
    ├── game_screen.dart     # Hauptspiel-Interface
    └── camera_screen.dart   # Kamera-Modus (in Entwicklung)

assets/
├── models/                  # KI-Modelle (TFLite)
└── labels/                  # Dartboard-Labels
```

## 🧠 KI-Integration

Das Projekt ist für die Integration von **YOLOv8-Nano TFLite Modellen** vorbereitet:

1. Lade ein Modell von [Roboflow DeepDarts](https://universe.roboflow.com/search?q=dartboard) herunter
2. Speichere es unter `assets/models/dart_model.tflite`
3. Passe die Labels in `assets/labels/dartboard_labels.txt` an
4. Integriere das Modell in `camera_screen.dart`

## 📱 Installation auf Android

```bash
# Mit ADB (Android Debug Bridge)
adb install build/app/outputs/flutter-apk/app-release.apk

# Oder: Datei auf Handy kopieren und manuell installieren
```

## 🤝 Beitragen

Verbesserungen sind willkommen! Erstelle einen Pull Request mit deinen Änderungen.

## 📄 Lizenz

MIT License - Frei verwendbar für private und kommerzielle Projekte.

---

**Viel Spaß beim Dart-Spielen!** 🎯
