class Mood {
  final String mood;
  final DateTime date;
  final String? note; // ✅ TAMBAHAN AMAN

  Mood({
    required this.mood,
    required this.date,
    this.note,
  });
}
