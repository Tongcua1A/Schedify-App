enum TaskCategory {
  work,
  personal,
  study,
  birthday,
  wishlist,
}

class TaskModel {
  final String id;
  final String title;
  final DateTime date;
  final TaskCategory category;
  bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    required this.date,
    required this.category,
    this.isCompleted = false,
  });
}
