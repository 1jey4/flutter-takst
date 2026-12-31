import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/riverpod_task.dart';

class RiverpodTasksState {
  final List<RiverpodTask> tasks;
  final bool isLoading;
  final String? errorMessage;

  const RiverpodTasksState({
    this.tasks = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  bool get isEmpty => !isLoading && tasks.isEmpty;

  RiverpodTasksState copyWith({
    List<RiverpodTask>? tasks,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RiverpodTasksState(
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class RiverpodTasksNotifier extends Notifier<RiverpodTasksState> {
  int _nextId = 1;

  @override
  RiverpodTasksState build() {
    return const RiverpodTasksState();
  }

  Future<void> loadTasks() async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future.delayed(const Duration(milliseconds: 300));
    state = state.copyWith(isLoading: false);
  }

  Future<void> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      state = state.copyWith(errorMessage: 'لا يمكن ترك عنوان المهمة فارغاً');
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    await Future.delayed(const Duration(milliseconds: 200));

    final newTask = RiverpodTask(id: _nextId++, title: trimmed);
    state = state.copyWith(
      tasks: [...state.tasks, newTask],
      isLoading: false,
      clearError: true,
    );
  }

  void toggleCompleteTask(int id) {
    final updated = state.tasks.map((task) {
      if (task.id == id) {
        return task.copyWith(isCompleted: !task.isCompleted);
      }
      return task;
    }).toList();

    state = state.copyWith(tasks: updated, clearError: true);
  }

  void deleteTask(int id) {
    final updated = state.tasks.where((task) => task.id != id).toList();
    state = state.copyWith(tasks: updated, clearError: true);
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

final riverpodTasksProvider =
    NotifierProvider<RiverpodTasksNotifier, RiverpodTasksState>(
  RiverpodTasksNotifier.new,
);
