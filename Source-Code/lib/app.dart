import 'package:material_ui/material_ui.dart';

import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/learning_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

class SkillFlowApp extends StatefulWidget {
  const SkillFlowApp({super.key});

  @override
  State<SkillFlowApp> createState() => _SkillFlowAppState();
}

class _SkillFlowAppState extends State<SkillFlowApp> {
  int _selectedIndex = 0;
  bool _showSplash = true;
  bool _showWelcome = true;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      const HomeScreen(),
      const ExploreScreen(),
      const LearningScreen(),
      const ProfileScreen(),
    ];

    return MaterialApp(
      title: 'SkillFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.light,
      themeMode: ThemeMode.light,
      home: _showSplash
          ? SplashScreen(onFinished: () => setState(() => _showSplash = false))
          : _showWelcome
          ? WelcomeScreen(
              onGetStarted: () => setState(() => _showWelcome = false),
              onLogin: () => setState(() => _showWelcome = false),
            )
          : Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.explore_outlined),
                    selectedIcon: Icon(Icons.explore),
                    label: 'Explore',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.school_outlined),
                    selectedIcon: Icon(Icons.school),
                    label: 'Learning',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
    );
  }
}
