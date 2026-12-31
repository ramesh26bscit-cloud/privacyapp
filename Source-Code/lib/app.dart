import 'package:material_ui/material_ui.dart';

import 'screens/checklist_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

class PrivoraApp extends StatefulWidget {
  const PrivoraApp({super.key});

  @override
  State<PrivoraApp> createState() => _PrivoraAppState();
}

class _PrivoraAppState extends State<PrivoraApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  bool _signedIn = false;

  void _handleGetStarted() {
    setState(() {
      _signedIn = true;
      _selectedIndex = 0;
    });
  }

  void _handleLogout() {
    setState(() {
      _signedIn = false;
      _selectedIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(onOpenDashboard: () => setState(() => _selectedIndex = 1)),
      const DashboardScreen(),
      const ChecklistScreen(),
      const QuizScreen(),
      SettingsScreen(onLogout: _handleLogout),
    ];

    return MaterialApp(
      title: 'Privora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _signedIn
          ? Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                  NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Dashboard'),
                  NavigationDestination(icon: Icon(Icons.checklist_outlined), selectedIcon: Icon(Icons.checklist), label: 'Checklist'),
                  NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quiz'),
                  NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
                ],
              ),
            )
          : LoginScreen(onGetStarted: _handleGetStarted),
    );
  }
}
