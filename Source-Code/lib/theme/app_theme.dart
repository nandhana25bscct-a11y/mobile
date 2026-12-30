import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const blue = Color(0xFF1565C0);
  static const lightBlue = Color(0xFF42A5F5);
  static const white = Color(0xFFFFFFFF);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: blue,
          brightness: Brightness.light,
        ).copyWith(
          primary: blue,
          onPrimary: white,
          secondary: lightBlue,
          onSecondary: white,
          surface: white,
          onSurface: const Color(0xFF102A43),
          surfaceContainerHighest: const Color(0xFFE3F2FD),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7FBFF),
        canvasColor: white,
        cardTheme: const CardThemeData(
          elevation: 0,
          color: white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: white,
          indicatorColor: const Color(0xFFBBDEFB),
          iconTheme: WidgetStateProperty.resolveWith(
            (states) => IconThemeData(
              color: states.contains(WidgetState.selected)
                  ? blue
                  : const Color(0xFF607D8B),
            ),
          ),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              color: states.contains(WidgetState.selected)
                  ? blue
                  : const Color(0xFF607D8B),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );

  static ThemeData get dark => light;
}
