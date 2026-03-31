import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/journal_entry.dart';
import '../../utils/app_theme.dart';

class JournalNotifier extends Notifier<List<JournalEntry>> {
  @override
  List<JournalEntry> build() {
    return [
      JournalEntry(
        id: '1',
        title: 'A beautiful day',
        content: 'Today was incredibly peaceful. I spent time outdoors and felt totally present.',
        date: DateTime.now().subtract(const Duration(days: 1)),
        cardColor: AppTheme.softMint,
      ),
      JournalEntry(
        id: '2',
        title: 'Feeling grateful',
        content: 'I realized how much my friends mean to me today.',
        date: DateTime.now().subtract(const Duration(days: 2)),
        cardColor: AppTheme.palePeach,
      ),
    ];
  }

  void addEntry(JournalEntry entry) {
    state = [entry, ...state];
  }
}

final journalProvider = NotifierProvider<JournalNotifier, List<JournalEntry>>(() {
  return JournalNotifier();
});
