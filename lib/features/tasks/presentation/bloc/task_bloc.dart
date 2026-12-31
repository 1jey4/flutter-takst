import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/update_task.dart';
import '../../domain/usecases/watch_tasks.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final WatchTasks watchTasks;
  final AddTask addTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;

  StreamSubscription<List<TaskEntity>>? _tasksSubscription;

  TaskBloc({
    required this.watchTasks,
    required this.addTask,
    required this.updateTask,
    required this.deleteTask,
  }) : super(TaskInitial()) {
    // مراقبة المهام من Drift مباشرة
    on<LoadTasksEvent>((event, emit) async {
      emit(TaskLoading());
      await _tasksSubscription?.cancel();
      _tasksSubscription = watchTasks().listen(
            (tasks) => add(TasksUpdatedInternalEvent(tasks)),
        onError: (error) => add(TasksErrorInternalEvent(error.toString())),
      );
    });

    // إضافة مهمة
    on<AddTaskEvent>((event, emit) async {
      try {
        await addTask(TaskEntity(title: event.title));
      } catch (e) {
        emit(TaskError(e.toString().replaceFirst('Exception: ', '')));
      }
    });

    // تغيير حالة اكتمال المهمة
    on<ToggleTaskEvent>((event, emit) async {
      try {
        await updateTask(event.id, event.isCompleted);
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });

    // حذف مهمة
    on<DeleteTaskEvent>((event, emit) async {
      try {
        await deleteTask(event.id);
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });

    // استقبال البيانات المحدّثة من Drift
    on<TasksUpdatedInternalEvent>((event, emit) {
      emit(TaskLoaded(List.from(event.tasks)));
    });

    on<TasksErrorInternalEvent>((event, emit) {
      emit(TaskError(event.message));
    });
  }

  @override
  Future<void> close() {
    _tasksSubscription?.cancel();
    return super.close();
  }
}