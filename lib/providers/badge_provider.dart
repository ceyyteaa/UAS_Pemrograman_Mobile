import 'package:flutter/material.dart';
import '../models/badge_model.dart';
import '../models/mood.dart';

class BadgeProvider with ChangeNotifier {
  final List<AchievementBadge> badges = [];

  void evaluate(List<Mood> moods) {
    badges.clear();

    if (moods.length >= 5) {
      badges.add(
        AchievementBadge(
          emoji: '🌱',
          title: 'Still Showing Up',
          description: 'You checked in consistently this week',
        ),
      );
    }

    final sadCount = moods.where((m) => m.mood == 'sad').length;
    if (sadCount >= 3) {
      badges.add(
        AchievementBadge(
          emoji: '🌧️',
          title: 'Brave in the Rain',
          description: 'You stayed strong on tough days',
        ),
      );
    }

    notifyListeners();
  }
}
