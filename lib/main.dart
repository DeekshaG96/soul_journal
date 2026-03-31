import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/auth/login_screen.dart';
import 'providers/auth_provider.dart';
import 'screens/journal/journal_screen.dart';
import 'screens/tracker/tracking_screen.dart';
import 'screens/mindfulness/mindfulness_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'services/notification_service.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    
    // Initialize services safely
    await NotificationService().init();
    
    runApp(const ProviderScope(child: SoulJournalApp()));
  } catch (e) {
    debugPrint("Initialization error: $e");
    // Run app even if init fails to show something to the user
    runApp(const ProviderScope(child: SoulJournalApp()));
  }
}

class SoulJournalApp extends ConsumerWidget {
  const SoulJournalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoggedIn = ref.watch(authProvider);

    return MaterialApp(
      title: 'Soul Journal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFDFBF7),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE6E6FA)),
        textTheme: GoogleFonts.interTextTheme(
          Theme.of(context).textTheme,
        ),
        useMaterial3: true,
      ),
      home: isLoggedIn ? const MainNavigationScreen() : const LoginScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const JournalScreen(),
    const TrackingScreen(),
    const MindfulnessScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined), 
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard'
          ),
          NavigationDestination(
            icon: Icon(Icons.book_outlined), 
            selectedIcon: Icon(Icons.book),
            label: 'Journal'
          ),
          NavigationDestination(
            icon: Icon(Icons.track_changes_outlined), 
            selectedIcon: Icon(Icons.track_changes),
            label: 'Trackers'
          ),
          NavigationDestination(
            icon: Icon(Icons.self_improvement_outlined), 
            selectedIcon: Icon(Icons.self_improvement),
            label: 'Mindfulness'
          ),
        ],
      ),
    );
  }
}
