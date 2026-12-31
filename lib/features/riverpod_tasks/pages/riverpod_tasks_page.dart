import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/task_riverpod_provider.dart';

class RiverpodTasksPage extends ConsumerStatefulWidget {
  const RiverpodTasksPage({super.key});

  @override
  ConsumerState<RiverpodTasksPage> createState() => _RiverpodTasksPageState();
}

class _RiverpodTasksPageState extends ConsumerState<RiverpodTasksPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(riverpodTasksProvider.notifier).loadTasks();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onAddTask() {
    ref.read(riverpodTasksProvider.notifier).addTask(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(riverpodTasksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة المهام (Riverpod)'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'أدخل عنوان المهمة',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _onAddTask(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: state.isLoading ? null : _onAddTask,
                  icon: const Icon(Icons.add),
                  label: const Text('إضافة'),
                ),
              ],
            ),
          ),
          if (state.errorMessage != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: MaterialBanner(
                backgroundColor: Colors.red.shade50,
                leading: const Icon(Icons.error_outline, color: Colors.red),
                content: Text(
                  state.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
                actions: [
                  TextButton(
                    onPressed: () =>
                        ref.read(riverpodTasksProvider.notifier).clearError(),
                    child: const Text('إغلاق'),
                  ),
                ],
              ),
            ),
          Expanded(
            child: _buildBody(state),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(RiverpodTasksState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'لا توجد مهام حالياً',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: state.tasks.length,
      itemBuilder: (context, index) {
        final task = state.tasks[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: ListTile(
            leading: Checkbox(
              value: task.isCompleted,
              onChanged: (_) {
                ref
                    .read(riverpodTasksProvider.notifier)
                    .toggleCompleteTask(task.id);
              },
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration:
                    task.isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              tooltip: 'حذف المهمة',
              onPressed: () {
                ref.read(riverpodTasksProvider.notifier).deleteTask(task.id);
              },
            ),
          ),
        );
      },
    );
  }
}
