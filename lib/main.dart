import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'level_selection.dart';


void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LevelSelectionPage(),
  ));
}

class MotusApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Motus',
      debugShowCheckedModeBanner: false,
      home: MotusHomePage(),
    );
  }
}

class MotusHomePage extends StatefulWidget {
  @override
  _MotusHomePageState createState() => _MotusHomePageState();
}

class _MotusHomePageState extends State<MotusHomePage> {
  static const int wordLength = 5;
  static const int maxAttempts = 6;

  List<String> wordList = [];
  String targetWord = '';
  List<String> guesses = [];
  String currentGuess = '';
  String message = '';

  @override
  void initState() {
    super.initState();
    loadWords();
  }

  Future<void> loadWords() async {
    String data = await rootBundle.loadString('assets/words.txt');
    setState(() {
      wordList = data
          .split('\n')
          .map((word) => word.trim().toUpperCase())
          .where((word) => word.length == wordLength)
          .toList();
      targetWord = wordList[Random().nextInt(wordList.length)];
    });
  }

  void submitGuess() {
    String guess = currentGuess.toUpperCase();
    if (guess.length != wordLength) {
      setState(() {
        message = 'Le mot doit avoir $wordLength lettres.';
      });
      return;
    }
    if (!wordList.contains(guess)) {
      setState(() {
        message = 'Mot non valide.';
      });
      return;
    }
    setState(() {
      guesses.add(guess);
      currentGuess = '';
      message = '';
    });

    if (guess == targetWord) {
      showDialog(
          context: context,
          builder: (_) => AlertDialog(
                title: Text('Bravo !'),
                content: Text('Vous avez trouvé le mot !'),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK'))
                ],
              ));
    } else if (guesses.length >= maxAttempts) {
      showDialog(
          context: context,
          builder: (_) => AlertDialog(
                title: Text('Perdu !'),
                content: Text('Le mot était : $targetWord'),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK'))
                ],
              ));
    }
  }

  Widget buildGrid() {
    List<Widget> rows = [];
    for (int i = 0; i < maxAttempts; i++) {
      String guess = i < guesses.length ? guesses[i] : '';
      List<Widget> letters = [];
      for (int j = 0; j < wordLength; j++) {
        String letter = j < guess.length ? guess[j] : '';
        Color color = Colors.grey.shade300;
        if (i < guesses.length) {
          if (letter == targetWord[j]) {
            color = Colors.green;
          } else if (targetWord.contains(letter)) {
            color = Colors.orange;
          } else {
            color = Colors.grey.shade500;
          }
        }
        letters.add(Container(
          width: 50,
          height: 50,
          margin: EdgeInsets.all(4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: color, border: Border.all(color: Colors.black)),
          child: Text(letter,
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black)),
        ));
      }
      rows.add(Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: letters,
      ));
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: rows,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Motus Prototype'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildGrid(),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50.0),
            child: TextField(
              textCapitalization: TextCapitalization.characters,
              maxLength: wordLength,
              onChanged: (val) {
                setState(() {
                  currentGuess = val.toUpperCase();
                });
              },
              onSubmitted: (_) => submitGuess(),
              decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Entrez un mot',
                  counterText: ''),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(onPressed: submitGuess, child: Text('Valider')),
          SizedBox(height: 10),
          Text(message, style: TextStyle(color: Colors.red)),
        ],
      ),
    );
  }
}
