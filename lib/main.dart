
import 'package:flutter/material.dart';

void main() {
  runApp(const AronliveApp());
}

const blue = Color(0xFF09172E);
const panel = Color(0xFF19365F);
const accent = Colors.lightBlueAccent;

class AronliveApp extends StatelessWidget {
  const AronliveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aronlive Launcher',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blue,
      appBar: AppBar(
        backgroundColor: blue,
        title: const Text('ARONLIVE LAUNCHER'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.videogame_asset,
              size: 90, color: accent),
          const SizedBox(height: 15),
          const Text(
            'MINECRAFT BEDROCK',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 25),
          menuButton('INICIAR MINECRAFT',
              Icons.play_arrow, () {}),
          menuButton('ADDONS', Icons.extension, () {}),
          menuButton('MUNDOS', Icons.public, () {}),
          menuButton('VERSIONES', Icons.layers, () {}),
          menuButton('AJUSTES', Icons.settings, () {}),
          const SizedBox(height: 20),
          const Text(
            'ARONLIVE LAUNCHER 0.3',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }
}

Widget menuButton(
    String title, IconData icon, VoidCallback action) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: SizedBox(
      height: 58,
      child: ElevatedButton.icon(
        onPressed: action,
        icon: Icon(icon),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: panel,
          foregroundColor: Colors.white,
        ),
      ),
    ),
  );
}
