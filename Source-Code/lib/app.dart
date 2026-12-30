import 'package:material_ui/material_ui.dart';

import 'screens/explore_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/favourite_store.dart';
import 'theme/app_theme.dart';

class SkillFlowApp extends StatefulWidget {
  const SkillFlowApp({super.key});

  @override
  State<SkillFlowApp> createState() => _SkillFlowAppState();
}

class _SkillFlowAppState extends State<SkillFlowApp> {
  int _selectedIndex = 0;
  String _userName = 'Learner';
  String _userEmail = 'learner@skillflow.app';
  String _userPhone = '+1 555 0100';
  bool _showSplash = true;
  bool _showWelcome = true;
  bool _showRegistration = false;
  bool _showLogin = false;
  bool _showForgotPassword = false;

  @override
  void initState() {
    super.initState();
    FavouriteStore.instance.load();
  }

  void _logout() {
    setState(() {
      _selectedIndex = 0;
      _showWelcome = true;
      _showRegistration = false;
      _showLogin = false;
      _showForgotPassword = false;
    });
  }

  @override
  Widget build(BuildContext context) {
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
              onGetStarted: () => setState(() {
                _showWelcome = false;
                _showRegistration = true;
              }),
              onLogin: () => setState(() {
                _showWelcome = false;
                _showLogin = true;
              }),
            )
          : _showRegistration
          ? RegistrationScreen(
              onBack: () => setState(() {
                _showRegistration = false;
                _showWelcome = true;
              }),
              onRegistered: (name, email, phone) => setState(() {
                _userName = name;
                _userEmail = email;
                _userPhone = phone;
                _showRegistration = false;
              }),
            )
          : _showLogin
          ? LoginScreen(
              onBack: () => setState(() {
                _showLogin = false;
                _showWelcome = true;
              }),
              onLoggedIn: (email) => setState(() {
                _userEmail = email;
                _showLogin = false;
              }),
              onForgotPassword: () => setState(() {
                _showLogin = false;
                _showForgotPassword = true;
              }),
            )
          : _showForgotPassword
          ? ForgotPasswordScreen(
              onBack: () => setState(() {
                _showForgotPassword = false;
                _showLogin = true;
              }),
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
            ),
    );
  }
}
