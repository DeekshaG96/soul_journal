import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../providers/mood_provider.dart';
import '../../providers/habit_provider.dart';
import '../../models/mood_entry.dart';
import '../../utils/app_theme.dart';

class TrackingScreen extends ConsumerWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moods = ref.watch(moodProvider);

    final moodOptions = [
      {'emoji': '😢', 'label': 'Sad', 'score': 1},
      {'emoji': '😔', 'label': 'Down', 'score': 2},
      {'emoji': '😐', 'label': 'Okay', 'score': 3},
      {'emoji': '😌', 'label': 'Calm', 'score': 4},
      {'emoji': '😊', 'label': 'Happy', 'score': 5},
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              Text(
                'Trackers',
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 24),
              
              // Today's Mood Selector
              Text(
                "How are you feeling today?",
                style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: moodOptions.map((mood) {
                  return GestureDetector(
                    onTap: () {
                      ref.read(moodProvider.notifier).addMood(
                        MoodEntry(
                          id: DateTime.now().toString(),
                          emoji: mood['emoji'] as String,
                          label: mood['label'] as String,
                          date: DateTime.now(),
                          score: mood['score'] as int,
                        )
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Mood saved: ${mood['label']}')),
                      );
                    },
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
                            ],
                          ),
                          child: Text(mood['emoji'] as String, style: const TextStyle(fontSize: 32)),
                        ),
                        const SizedBox(height: 8),
                        Text(mood['label'] as String, style: GoogleFonts.inter(fontSize: 12)),
                      ],
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 48),
              
              // Mood History Chart
              Text(
                "Mood Trends",
                style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 24),
              Container(
                height: 200,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
                  ],
                ),
                child: LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    minX: 0,
                    maxX: moods.length.toDouble() - 1,
                    minY: 0,
                    maxY: 6,
                    lineBarsData: [
                      LineChartBarData(
                        spots: moods.asMap().entries.map((e) {
                          return FlSpot(e.key.toDouble(), e.value.score.toDouble());
                        }).toList().reversed.toList(),
                        isCurved: true,
                        color: AppTheme.softMint,
                        barWidth: 4,
                        isStrokeCapRound: true,
                        dotData: const FlDotData(show: true),
                        belowBarData: BarAreaData(
                          show: true,
                          color: AppTheme.softMint.withOpacity(0.2),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 48),
              
              // Habits
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Daily Habits",
                    style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  const Icon(Icons.add, color: AppTheme.textLight),
                ],
              ),
              const SizedBox(height: 16),
              ...ref.watch(habitProvider).map((habit) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
                    ],
                  ),
                  child: CheckboxListTile(
                    value: habit.isCompletedToday,
                    onChanged: (_) => ref.read(habitProvider.notifier).toggleHabit(habit.id),
                    title: Text(
                      habit.title,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        decoration: habit.isCompletedToday ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text('Streak: ${habit.streakCount} days', style: const TextStyle(fontSize: 12)),
                    activeColor: AppTheme.softMint,
                    checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  ),
                );
              }),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
