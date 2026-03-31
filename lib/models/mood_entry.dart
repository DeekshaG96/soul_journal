class MoodEntry {
  final String id;
  final String emoji;
  final String label;
  final DateTime date;
  final int score; // 1 to 5 for charting

  MoodEntry({
    required this.id,
    required this.emoji,
    required this.label,
    required this.date,
    required this.score,
  });
}
