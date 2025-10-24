import 'package:flutter/foundation.dart';
import 'dart:developer' as developer;

import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository.dart';

/// Provider for managing task state.
///
/// Uses [ChangeNotifier] to notify listeners of task changes.
class TaskProvider extends ChangeNotifier {
  /// Creates a [TaskProvider] with the given [TaskRepository].
  TaskProvider({required TaskRepository taskRepository})
      : _taskRepository = taskRepository;

  final TaskRepository _taskRepository;

  List<TaskModel> _tasks = [];
  bool _isLoading = false;
  String? _errorMessage;

  /// Returns the list of all tasks.
  List<TaskModel> get tasks => List.unmodifiable(_tasks);

  /// Returns only incomplete tasks.
  List<TaskModel> get incompleteTasks =>
      _tasks.where((task) => !task.isCompleted).toList();

  /// Returns only completed tasks.
  List<TaskModel> get completedTasks =>
      _tasks.where((task) => task.isCompleted).toList();

  /// Returns the count of incomplete tasks.
  int get incompleteTasksCount =>
      _tasks.where((task) => !task.isCompleted).length;

  /// Returns true if a task operation is in progress.
  bool get isLoading => _isLoading;

  /// Returns the last error message, or null if no error occurred.
  String? get errorMessage => _errorMessage;

  /// Fetches all tasks from the repository.
  Future<void> fetchTasks() async {
    _setLoading(true);
    _clearError();

    try {
      final tasks = await _taskRepository.fetchTasks();
      _tasks = tasks;

      developer.log(
        'Fetched ${tasks.length} tasks',
        name: 'TaskProvider',
      );
    } catch (e) {
      _setError('Failed to fetch tasks: $e');

      developer.log(
        'Failed to fetch tasks: $e',
        name: 'TaskProvider',
        level: 1000,
        error: e,
      );
    } finally {
      _setLoading(false);
    }
  }

  /// Creates a new task with the given title and description.
  Future<bool> createTask({
    required String title,
    required String description,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final task = await _taskRepository.createTask(
        title: title,
        description: description,
      );

      _tasks.insert(0, task);
      _setLoading(false);

      developer.log(
        'Task created: ${task.title}',
        name: 'TaskProvider',
      );

      return true;
    } catch (e) {
      _setError('Failed to create task: $e');
      _setLoading(false);

      developer.log(
        'Failed to create task: $e',
        name: 'TaskProvider',
        level: 1000,
        error: e,
      );

      return false;
    }
  }

  /// Toggles the completion status of a task.
  Future<void> toggleTaskCompletion(String taskId) async {
    _clearError();

    try {
      final updatedTask = await _taskRepository.toggleTaskCompletion(taskId);

      final index = _tasks.indexWhere((t) => t.id == taskId);
      if (index != -1) {
        _tasks[index] = updatedTask;
        notifyListeners();
      }

      developer.log(
        'Task ${updatedTask.id} completion toggled',
        name: 'TaskProvider',
      );
    } catch (e) {
      _setError('Failed to update task: $e');

      developer.log(
        'Failed to toggle task completion: $e',
        name: 'TaskProvider',
        level: 1000,
        error: e,
      );
    }
  }

  /// Deletes a task by ID.
  Future<bool> deleteTask(String taskId) async {
    _clearError();

    try {
      final deleted = await _taskRepository.deleteTask(taskId);

      if (deleted) {
        _tasks.removeWhere((t) => t.id == taskId);
        notifyListeners();

        developer.log(
          'Task deleted: $taskId',
          name: 'TaskProvider',
        );
      }

      return deleted;
    } catch (e) {
      _setError('Failed to delete task: $e');

      developer.log(
        'Failed to delete task: $e',
        name: 'TaskProvider',
        level: 1000,
        error: e,
      );

      return false;
    }
  }

  /// Clears the current error message.
  void clearError() {
    _clearError();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

