import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/mood_provider.dart';

class WeeklyRecapScreen extends StatelessWidget {
  const WeeklyRecapScreen({super.key});

  // 🎨 WARNA SOLID PER MOOD (AMAN LIGHT & DARK)
  static const Map<String, Color> moodColors = {
    'Happy 😊': Color(0xFFFFC83D),
    'Excited 🤩': Color(0xFFFF9F1C),
    'Motivated 🔥': Color(0xFFFF6F61),
    'Chill 😌': Color(0xFF6BCF9B),
    'Calm 😇': Color(0xFF4D96FF),
    'Sad 😔': Color(0xFF6C63FF),
    'Tired 😴': Color(0xFF8D99AE),
    'Angry 😡': Color(0xFFE63946),
    'Anxious 😰': Color(0xFF9D4EDD),
    'Loved 🥰': Color(0xFFFF5D8F),
  };

  @override
  Widget build(BuildContext context) {
    final moods = context.watch<MoodProvider>().moods;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // 🔢 HITUNG MOOD
    final Map<String, int> moodCount = {};
    for (var m in moods) {
      moodCount[m.mood] = (moodCount[m.mood] ?? 0) + 1;
    }

    // 🏆 TOP MOOD
    final topMood = moodCount.isEmpty
        ? null
        : moodCount.entries.reduce((a, b) => a.value > b.value ? a : b).key;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF1C1B29) : const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text('Weekly Recap 📊'),
        centerTitle: true,
        backgroundColor:
            isDark ? const Color(0xFF2A2550) : const Color(0xFFFFE9A7),
        foregroundColor: isDark ? Colors.white : Colors.black,
        elevation: 0,
      ),
      body: moods.isEmpty
          ? const Center(
              child: Text(
                'No mood recorded yet 😔',
                style: TextStyle(fontSize: 16),
              ),
            )
          : Column(
              children: [
                const SizedBox(height: 20),

                // 🏆 BADGE TOP MOOD (TETAP ADA)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF2F2A4A)
                        : const Color(0xFFFFF1C1),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        color: Colors.black.withOpacity(0.15),
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.emoji_events, size: 28),
                      const SizedBox(width: 10),
                      Text(
                        'Top Mood: $topMood',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 📊 CHART DENGAN ANIMASI HALUS
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: moodCount.entries.map((e) {
                      final progress = e.value / moods.length;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // LABEL
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  e.key,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color:
                                        isDark ? Colors.white : Colors.black,
                                  ),
                                ),
                                Text(
                                  '${e.value}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color:
                                        isDark ? Colors.white : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            // 🌈 PROGRESS BAR ANIMASI
                            TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: progress),
                              duration:
                                  const Duration(milliseconds: 900),
                              curve: Curves.easeOutCubic,
                              builder: (_, value, __) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: LinearProgressIndicator(
                                    value: value,
                                    minHeight: 12,
                                    backgroundColor: isDark
                                        ? Colors.white12
                                        : Colors.grey.shade300,
                                    color: moodColors[e.key] ??
                                        Colors.amber,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
    );
  }
}
