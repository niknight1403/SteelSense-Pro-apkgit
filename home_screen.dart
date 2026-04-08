import 'package:flutter/material.dart';
import 'game_screen.dart';
import 'camera_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.grey[900]!, Colors.black],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo oder Icon
            Icon(Icons.sports_baseball, size: 100, color: Colors.greenAccent),
            SizedBox(height: 20),
            Text(
              "STEELSENSE PRO",
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            Text(
              "AI-POWERED DART SCORING",
              style: TextStyle(
                color: Colors.greenAccent,
                fontSize: 14,
                letterSpacing: 1.5,
              ),
            ),
            SizedBox(height: 60),
            
            _menuButton(
              context, 
              "NEUES SPIEL", 
              Icons.play_arrow, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => GameScreen())),
              Colors.greenAccent
            ),
            SizedBox(height: 20),
            _menuButton(
              context, 
              "KAMERA-MODUS", 
              Icons.camera_alt, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => CameraScreen())),
              Colors.blueAccent
            ),
            SizedBox(height: 20),
            _menuButton(
              context, 
              "EINSTELLUNGEN", 
              Icons.settings, 
              () {},
              Colors.white24
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context, String title, IconData icon, VoidCallback onPressed, Color color) {
    return SizedBox(
      width: 280,
      height: 60,
      child: ElevatedButton.icon(
        icon: Icon(icon, color: Colors.white),
        label: Text(
          title, 
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withOpacity(0.2),
          side: BorderSide(color: color, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: onPressed,
      ),
    );
  }
}
