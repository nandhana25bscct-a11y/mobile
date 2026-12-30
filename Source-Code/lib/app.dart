import 'package:material_ui/material_ui.dart';

import 'screens/explore_screen.dart';
import 'screens/course_comparison_screen.dart';
import 'screens/course_details_screen.dart';
import 'screens/enrollment_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/training_centres_screen.dart';
import 'services/favourite_store.dart';
import 'theme/app_theme.dart';

class SkillFlowApp extends StatefulWidget {
  const SkillFlowApp({super.key});

  @override
  State<SkillFlowApp> createState() => _SkillFlowAppState();
}

class _SkillFlowAppState extends State<SkillFlowApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  int _selectedIndex = 0;
  String _userName = 'Learner';
  String _userEmail = 'learner@skillflow.app';
  String _userPhone = '+1 555 0100';

  @override
  void initState() {
    super.initState();
    FavouriteStore.instance.load();
  }

  void _logout() {
    setState(() {
      _selectedIndex = 0;
    });
    _navigatorKey.currentState?.pushNamedAndRemoveUntil(
      '/welcome',
      (route) => false,
    );
  }

  Widget _buildMainScaffold() {
    final destinations = <Widget>[
      const HomeScreen(),
      const ExploreScreen(),
      const SavedScreen(),
      ProfileScreen(
        name: _userName,
        email: _userEmail,
        phone: _userPhone,
        onLogout: _logout,
      ),
    ];

    return Scaffold(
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
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'SkillFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.light,
      themeMode: ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(
          onFinished: () => Navigator.pushReplacementNamed(context, '/welcome'),
        ),
        '/welcome': (context) => WelcomeScreen(
          onGetStarted: () => Navigator.pushNamed(context, '/register'),
          onLogin: () => Navigator.pushNamed(context, '/login'),
        ),
        '/register': (context) => RegistrationScreen(
          onBack: () => Navigator.pop(context),
          onRegistered: (name, email, phone) {
            setState(() {
              _userName = name;
              _userEmail = email;
              _userPhone = phone;
            });
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/main',
              (route) => false,
            );
          },
        ),
        '/login': (context) => LoginScreen(
          onBack: () => Navigator.pop(context),
          onLoggedIn: (email) {
            setState(() => _userEmail = email);
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/main',
              (route) => false,
            );
          },
          onForgotPassword: () =>
              Navigator.pushNamed(context, '/forgot-password'),
        ),
        '/forgot-password': (context) =>
            ForgotPasswordScreen(onBack: () => Navigator.pop(context)),
        '/main': (context) => _buildMainScaffold(),
        '/compare-courses': (context) => const CourseComparisonScreen(),
        '/training-centres': (context) => const TrainingCentresScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/course-details') {
          final arguments = settings.arguments as Map<String, dynamic>? ?? {};
          return MaterialPageRoute<void>(
            builder: (_) => CourseDetailsScreen(
              title: arguments['title'] as String? ?? 'Course',
              category: arguments['category'] as String? ?? 'Skill',
              icon: arguments['icon'] as IconData? ?? Icons.school,
              fees: arguments['fees'] as String? ?? 'Free',
              duration: arguments['duration'] as String? ?? 'Self-paced',
              eligibility: arguments['eligibility'] as String? ?? 'Open to all',
            ),
            settings: settings,
          );
        }
        if (settings.name == '/enroll') {
          final arguments =
              settings.arguments as Map<String, String>? ?? {};
          return MaterialPageRoute<void>(
            builder: (_) => EnrollmentScreen(
              courseTitle:
                  arguments['title'] ?? 'SkillFlow Course',
              fees: arguments['fees'] ?? 'Free',
            ),
            settings: settings,
          );
        }
        return null;
      },
    );
  }
}
