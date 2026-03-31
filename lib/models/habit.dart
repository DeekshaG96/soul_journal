class Habit {
  final String id;
  final String title;
  final int streakCount;
  final bool isCompletedToday;

  Habit({
    required this.id,
    required this.title,
    this.streakCount = 0,
    this.isCompletedToday = false,
  });

  Habit copyWith({
    String? title,
    int? streakCount,
    bool? isCompletedToday,
  }) {
    return Habit(
      id: id,
      title: title ?? this.title,
      streakCount: streakCount ?? this.streakCount,
      isCompletedToday: isCompletedToday ?? this.isCompletedToday,
    );
  }
}
