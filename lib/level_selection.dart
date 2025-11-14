import 'package:flutter/material.dart';
import 'level.dart';
import 'motus_home.dart';

class LevelSelectionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Choisis ton niveau")),
      body: ListView(
        children: levels.map((level) {
          return ListTile(
            title: Text(level.name),
            subtitle: Text("${level.wordLength} lettres, ${level.maxAttempts} essais"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MotusHomePage(level: level),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
