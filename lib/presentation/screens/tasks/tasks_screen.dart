import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/app_provider_extension.dart';
import '../../widgets/task_item.dart';
import '../../widgets/add_task_dialog.dart';

/// Tasks screen displaying the list of tasks.
///
/// Allows users to view, add, complete, and delete tasks.
class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  bool _showCompletedOnly = false;

  @override
  void initState() {
    super.initState();
    // Fetch tasks when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final taskProvider = context.taskProvider;
      if (taskProvider.tasks.isEmpty) {
        taskProvider.fetchTasks();
      }
    });
  }

  Future<void> _showAddTaskDialog() async {
    await showDialog<void>(
      context: context,
      builder: (context) => const AddTaskDialog(),
    );
  }

  Future<void> _handleLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await context.authProvider.logout();
      if (mounted) {
        context.go('/login');
      }
    }
  }

  Future<void> _handleRefresh() async {
    await context.taskProvider.fetchTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          // Theme toggle button
          ListenableBuilder(
            listenable: context.themeProvider,
            builder: (context, _) {
              return IconButton(
                icon: Icon(
                  context.themeProvider.isDarkMode
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
                onPressed: () => context.themeProvider.toggleTheme(),
                tooltip: 'Toggle theme',
              );
            },
          ),
          // Logout button
          IconButton(
            icon: const Icon(Icons.logout_outlined),
            onPressed: _handleLogout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter toggle
          _TaskFilterToggle(
            showCompletedOnly: _showCompletedOnly,
            onToggle: (value) {
              setState(() {
                _showCompletedOnly = value;
              });
            },
          ),

          // Task list
          Expanded(
            child: ListenableBuilder(
              listenable: context.taskProvider,
              builder: (context, _) {
                final taskProvider = context.taskProvider;

                if (taskProvider.isLoading && taskProvider.tasks.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (taskProvider.errorMessage != null) {
                  return _ErrorView(
                    message: taskProvider.errorMessage!,
                    onRetry: _handleRefresh,
                  );
                }

                final tasks = _showCompletedOnly
                    ? taskProvider.completedTasks
                    : taskProvider.tasks;

                if (tasks.isEmpty) {
                  return _EmptyView(
                    showCompletedOnly: _showCompletedOnly,
                  );
                }

                return RefreshIndicator(
                  onRefresh: _handleRefresh,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return TaskItem(
                        task: tasks[index],
                        onToggleComplete: () {
                          taskProvider.toggleTaskCompletion(tasks[index].id);
                        },
                        onDelete: () async {
                          await taskProvider.deleteTask(tasks[index].id);
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTaskDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
    );
  }
}

/// Filter toggle widget for switching between all and completed tasks.
class _TaskFilterToggle extends StatelessWidget {
  const _TaskFilterToggle({
    required this.showCompletedOnly,
    required this.onToggle,
  });

  final bool showCompletedOnly;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        border: Border(
          bottom: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: false,
                  label: Text('All Tasks'),
                  icon: Icon(Icons.list_rounded),
                ),
                ButtonSegment(
                  value: true,
                  label: Text('Completed'),
                  icon: Icon(Icons.check_circle_outline),
                ),
              ],
              selected: {showCompletedOnly},
              onSelectionChanged: (Set<bool> selection) {
                onToggle(selection.first);
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Empty state view when there are no tasks.
class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.showCompletedOnly});

  final bool showCompletedOnly;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Icon(
            showCompletedOnly
                ? Icons.check_circle_outline
                : Icons.inbox_outlined,
            size: 80,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
            const SizedBox(height: 16),
            Text(
              showCompletedOnly
                  ? 'No completed tasks yet'
                  : 'No tasks yet',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              showCompletedOnly
                  ? 'Complete some tasks to see them here'
                  : 'Tap the + button to add your first task',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Error view when task fetching fails.
class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: colorScheme.error.withValues(alpha: 0.7),
          ),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

