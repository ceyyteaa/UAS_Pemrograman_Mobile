import 'package:flutter/material.dart';

class MusicProvider extends ChangeNotifier {
  String currentMood = 'happy';

  void setMood(String mood) {
    currentMood = mood;
    notifyListeners();
  }
}
