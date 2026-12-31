class TaskEntity {
  final int? id;
  final String title;
  final bool isCompleted;

  const TaskEntity({
    this.id,
    required this.title,
    this.isCompleted = false,
  });
}