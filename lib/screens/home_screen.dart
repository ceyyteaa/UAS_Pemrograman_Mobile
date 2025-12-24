import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/mood_provider.dart';
import '../providers/theme_provider.dart';
import '../services/quote_service.dart';

import 'add_mood_screen.dart';
import 'weekly_recap_screen.dart';
import 'music_screen.dart';
import 'profile_dashboard_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // ✅ VALIDASI KELUAR APLIKASI (BUKAN LOGOUT)
  Future<bool> _onExitApp(BuildContext context) async {
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Exit App'),
        content: const Text(
          'Are you sure you want to exit the application?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Exit'),
          ),
        ],
      ),
    );

    if (shouldExit == true) {
      SystemNavigator.pop(); // ✅ keluar aplikasi (BUKAN logout)
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    final moods = context.watch<MoodProvider>().moods;
    final theme = context.watch<ThemeProvider>();

    return WillPopScope(
      onWillPop: () => _onExitApp(context),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Mood Spark ✨',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.person),
              tooltip: 'Profile',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileDashboardScreen(),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.music_note),
              tooltip: 'Music',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MusicScreen(),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.bar_chart),
              tooltip: 'Weekly Recap',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WeeklyRecapScreen(),
                  ),
                );
              },
            ),
            AnimatedRotation(
              turns: theme.isDark ? 0.5 : 0,
              duration: const Duration(milliseconds: 400),
              child: IconButton(
                icon: Icon(
                  theme.isDark ? Icons.dark_mode : Icons.light_mode,
                ),
                onPressed: () {
                  context.read<ThemeProvider>().toggleTheme();
                },
              ),
            ),
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Logout',
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Logout'),
                    content: const Text(
                      'Are you sure you want to logout?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
                );

                if (confirm == true) {
                  Navigator.pop(context); // balik ke login
                }
              },
            ),
          ],
        ),

        // ================= BODY =================
        body: Column(
          children: [
            // ✅ QUOTE SECTION (AMAN – TANPA ERROR)
            FutureBuilder<String>(
              future: QuoteService.getQuote(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    snapshot.data ?? 'Your feelings matter today 🤍',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withOpacity(0.7),
                        ),
                  ),
                );
              },
            ),

            // ✅ LIST MOOD (TIDAK DIUBAH)
            Expanded(
              child: moods.isEmpty
                  ? const Center(
                      child: Text(
                        'No mood recorded yet 🥹\nTap + to add one!',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: moods.length,
                      itemBuilder: (context, index) {
                        final mood = moods[index];
                        return Card(
                          elevation: 3,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(mood.mood),
                            subtitle: Text(
                              mood.date.toLocal().toString().split(' ')[0],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => AddMoodScreen(
                                          editIndex: index,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () async {
                                    final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (_) => AlertDialog(
                                        title: const Text('Delete Mood'),
                                        content: const Text(
                                          'Delete this mood?',
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, false),
                                            child: const Text('Cancel'),
                                          ),
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, true),
                                            child: const Text('Delete'),
                                          ),
                                        ],
                                      ),
                                    );

                                    if (confirm == true) {
                                      context
                                          .read<MoodProvider>()
                                          .deleteMood(index);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddMoodScreen(),
              ),
            );
          },
          child: const Icon(Icons.add, size: 28),
        ),
      ),
    );
  }
}
