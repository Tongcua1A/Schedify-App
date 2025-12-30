import 'package:flutter/material.dart';

class TaskProvider with ChangeNotifier {
  // ─── Sample data ─────────────────────────
  Map<String, int> _dailyCompletion = {
    'Mon': 3,
    'Tue': 5,
    'Wed': 2,
    'Thu': 4,
    'Fri': 6,
    'Sat': 1,
    'Sun': 0,
  };

  Map<String, int> _categoryCounts = {
    'Personal': 3,
    'Work': 5,
    'Birthday': 2,
    'School': 4,
  };

  int _pendingTasks = 7;
  int _completedTasks = 25;

  // ─── Getters ─────────────────────────────
  Map<String, int> get dailyCompletion => _dailyCompletion;
  Map<String, int> get categoryCounts => _categoryCounts;
  int get pendingTasks => _pendingTasks;
  int get completedTasks => _completedTasks;

  // ─── Optional: Methods to update tasks ────
  void addPendingTask() {
    _pendingTasks += 1;
    notifyListeners();
  }

  void completeTask() {
    if (_pendingTasks > 0) {
      _pendingTasks -= 1;
      _completedTasks += 1;
      notifyListeners();
    }
  }

  void updateDailyCompletion(String day, int count) {
    _dailyCompletion[day] = count;
    notifyListeners();
  }

  void updateCategoryCount(String category, int count) {
    _categoryCounts[category] = count;
    notifyListeners();
  }
}
