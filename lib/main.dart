import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/mood_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MoodSparkApp());
}

class MoodSparkApp extends StatelessWidget {
  const MoodSparkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MoodProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          final isDark = theme.isDark;

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              brightness: Brightness.light,
              scaffoldBackgroundColor: const Color(0xFFFFFBF0),
              primaryColor: const Color(0xFFFFF1A8),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFFFFF1A8),
                foregroundColor: Color(0xFF3A2E6E),
                elevation: 0,
              ),
              colorScheme: ColorScheme.light(
                primary: const Color(0xFFFFF1A8),
                secondary: const Color(0xFFB197FC),
              ),
              floatingActionButtonTheme: const FloatingActionButtonThemeData(
                backgroundColor: Color(0xFFB197FC),
                foregroundColor: Colors.white,
              ),
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              scaffoldBackgroundColor: const Color(0xFF1E1B2E),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF2B235A),
                foregroundColor: Color(0xFFFFF1A8),
              ),
              colorScheme: ColorScheme.dark(
                primary: const Color(0xFF3A2E6E),
                secondary: const Color(0xFFFFF1A8),
              ),
              floatingActionButtonTheme: const FloatingActionButtonThemeData(
                backgroundColor: Color(0xFFFFF1A8),
                foregroundColor: Color(0xFF3A2E6E),
              ),
            ),
            themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

            // 🌟 SPLASH
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
