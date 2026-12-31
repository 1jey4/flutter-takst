class RiverpodTask {
  final int id;
  final String title;
  final bool isCompleted;

  const RiverpodTask({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  RiverpodTask copyWith({
    int? id,
    String? title,
    bool? isCompleted,
  }) {
    return RiverpodTask(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
