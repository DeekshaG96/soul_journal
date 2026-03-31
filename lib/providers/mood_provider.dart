import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/mood_entry.dart';

class MoodNotifier extends Notifier<List<MoodEntry>> {
  @override
  List<MoodEntry> build() {
    return [
      MoodEntry(id: '1', emoji: '😌', label: 'Calm', date: DateTime.now().subtract(const Duration(days: 1)), score: 4),
      MoodEntry(id: '2', emoji: '😊', label: 'Happy', date: DateTime.now().subtract(const Duration(days: 2)), score: 5),
      MoodEntry(id: '3', emoji: '😔', label: 'Sad', date: DateTime.now().subtract(const Duration(days: 3)), score: 2),
      MoodEntry(id: '4', emoji: '😐', label: 'Okay', date: DateTime.now().subtract(const Duration(days: 4)), score: 3),
    ];
  }

  void addMood(MoodEntry entry) {
    state = [entry, ...state];
  }
}

final moodProvider = NotifierProvider<MoodNotifier, List<MoodEntry>>(() {
  return MoodNotifier();
});
