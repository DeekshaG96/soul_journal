import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../providers/mood_provider.dart';
import '../../providers/habit_provider.dart';
import '../../providers/journal_provider.dart';
import '../../utils/app_theme.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitProvider);
    final moods = ref.watch(moodProvider);
    final journals = ref.watch(journalProvider);

    final completedHabits = habits.where((h) => h.isCompletedToday).length;
    final totalHabits = habits.length;
    final overallMood = moods.isNotEmpty ? moods.first.label : 'Neutral';

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              
              // Greeting
              Text(
                'Good Morning,',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: AppTheme.textLight,
                ),
              ),
              Text(
                'Soul Explorer',
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 32),

              // Summary Cards
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      'Habits',
                      '$completedHabits/$totalHabits',
                      'Completed today',
                      AppTheme.softMint,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      'Mood',
                      overallMood,
                      'Recent feeling',
                      AppTheme.palePeach,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildStatCard(
                'Journal Entries',
                '${journals.length} total',
                'Keep writing your story!',
                AppTheme.lavender,
                isFullWidth: true,
              ),

              const SizedBox(height: 48),

              // Daily Recommendation
              Text(
                'Action of the Day',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.pastelGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.self_improvement, color: AppTheme.textDark),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('5 Min Meditation', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16)),
                          Text('Take a moment to center yourself.', style: GoogleFonts.inter(fontSize: 14, color: AppTheme.textLight)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String subtitle, Color color, {bool isFullWidth = false}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w500, color: AppTheme.textDark.withOpacity(0.8))),
          const SizedBox(height: 8),
          Text(value, style: GoogleFonts.poppins(fontSize: isFullWidth ? 24 : 28, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
          const SizedBox(height: 4),
          Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: AppTheme.textDark.withOpacity(0.7))),
        ],
      ),
    );
  }
}
