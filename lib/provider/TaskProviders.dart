import 'package:flutter/material.dart';

class TaskProvider extends ChangeNotifier {
  // Example task stats
  Map<String, int> dailyCompletion = {
    'Mon': 3,
    'Tue': 5,
    'Wed': 2,
    'Thu': 7,
    'Fri': 4,
    'Sat': 0,
    'Sun': 1,
  };

  Map<String, int> categoryCounts = {
    'Personal': 4,
    'Work': 10,
    'Birthday': 2,
    'School': 3,
  };

  int pendingTasks = 5;
  int completedTasks = 25;

  // Example method to update tasks
  void completeTask(String category) {
    completedTasks++;
    categoryCounts[category] = (categoryCounts[category] ?? 0) - 1;
    notifyListeners();
  }

  void addTask(String category) {
    final today = DateTime.now().weekday;
    final key = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'][today - 1];
    dailyCompletion[key] = (dailyCompletion[key] ?? 0) + 1;
    categoryCounts[category] = (categoryCounts[category] ?? 0) + 1;
    notifyListeners();
  }
}
