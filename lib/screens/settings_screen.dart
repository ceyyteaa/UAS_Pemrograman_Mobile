import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings ⚙️'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== DARK MODE TOGGLE =====
            Card(
              child: SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('Toggle app theme'),
                value: themeProvider.isDark == ThemeMode.dark,
                onChanged: (_) {
                  themeProvider.toggleTheme();
                },
                secondary: const Icon(Icons.dark_mode),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'MoodSpark Gen Z ✨\nStay aware of your feelings 💛',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
