class Level {
  final String name;
  final int wordLength;
  final int maxAttempts;

  Level({required this.name, required this.wordLength, required this.maxAttempts});
}

List<Level> levels = [
  Level(name: "Débutant", wordLength: 4, maxAttempts: 6),
  Level(name: "Intermédiaire", wordLength: 5, maxAttempts: 6),
  Level(name: "Avancé", wordLength: 6, maxAttempts: 7),
  Level(name: "Expert", wordLength: 7, maxAttempts: 7),
];
