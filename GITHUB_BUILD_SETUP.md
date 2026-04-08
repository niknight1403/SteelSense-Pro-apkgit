# 🚀 GitHub Actions - Automatische APK-Erstellung

Diese Anleitung zeigt dir, wie du die **SteelSense Pro App** automatisch in der Cloud bauen kannst, ohne Flutter lokal zu installieren.

## 📋 Schritt-für-Schritt Anleitung

### 1. GitHub Repository erstellen
1. Gehe zu [github.com/new](https://github.com/new)
2. Gib einen Namen ein (z.B. `steelsense-pro`)
3. Wähle **Public** oder **Private** (wie du möchtest)
4. Klicke auf **"Create repository"**

### 2. Projekt hochladen
Öffne dein Terminal/CMD und führe folgende Befehle aus:

```bash
# Navigiere zum Projektordner
cd steelsense_pro

# Initialisiere Git
git init
git add .
git commit -m "Initial commit: SteelSense Pro"

# Verbinde mit deinem GitHub Repository
git remote add origin https://github.com/DEIN_USERNAME/steelsense-pro.git
git branch -M main
git push -u origin main
```

### 3. APK automatisch bauen
Jetzt passiert die Magie! GitHub Actions wird automatisch:
- Den Code herunterladen
- Flutter installieren
- Die APK bauen
- Die fertige APK als Download zur Verfügung stellen

**Der Build startet automatisch nach jedem Push.**

### 4. Die APK herunterladen
Nach dem Push:
1. Gehe zu deinem Repository auf GitHub
2. Klicke auf **"Actions"** (oben in der Navigation)
3. Wähle den neuesten Build aus
4. Scrolle nach unten zu **"Artifacts"**
5. Lade **"app-release"** herunter und entpacke die APK

## 🏷️ Releases erstellen (Optional)
Wenn du einen **Release** erstellen möchtest, wird die APK automatisch zum Download bereitgestellt:

```bash
git tag v1.0.0
git push origin v1.0.0
```

Dann findest du die APK unter **"Releases"** auf GitHub.

## 🔧 Troubleshooting

**Build schlägt fehl?**
- Gehe zu **"Actions"** und klicke auf den fehlgeschlagenen Build
- Lies die Fehlerausgabe durch
- Häufige Probleme: Fehlende Dependencies in `pubspec.yaml` oder Syntax-Fehler

**Keine Artifacts sichtbar?**
- Der Build muss erfolgreich sein
- Warte 2-3 Minuten nach dem Push
- Aktualisiere die Seite (F5)

## 📱 APK installieren
Sobald du die APK hast:
1. Verbinde dein Android-Handy mit dem PC
2. Kopiere die APK auf dein Telefon
3. Öffne die APK und installiere sie
4. Alternativ: Nutze `adb install app-release.apk` (mit Android SDK)

---

**Fertig!** Du hast jetzt eine vollautomatische CI/CD Pipeline für deine Dart-App! 🎯
