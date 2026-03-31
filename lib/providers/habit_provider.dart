import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/habit.dart';

class HabitNotifier extends Notifier<List<Habit>> {
  @override
  List<Habit> build() {
    return [
      Habit(id: '1', title: 'Drink 2L Water', streakCount: 5, isCompletedToday: true),
      Habit(id: '2', title: 'Read 10 pages', streakCount: 2),
      Habit(id: '3', title: 'Morning Stretch', streakCount: 12),
    ];
  }

  void toggleHabit(String id) {
    state = [
      for (final habit in state)
        if (habit.id == id)
          habit.copyWith(
            isCompletedToday: !habit.isCompletedToday,
            streakCount: habit.isCompletedToday ? habit.streakCount - 1 : habit.streakCount + 1,
          )
        else
          habit
    ];
  }
}

final habitProvider = NotifierProvider<HabitNotifier, List<Habit>>(() {
  return HabitNotifier();
});
