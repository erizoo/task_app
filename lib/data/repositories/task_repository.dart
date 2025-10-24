import 'dart:developer' as developer;
import '../models/task_model.dart';

/// Repository for handling task operations.
///
/// This repository provides mock data for development.
/// Can be easily replaced with real API implementation.
class TaskRepository {
  /// Creates a [TaskRepository] instance.
  TaskRepository();

  // Mock task storage
  final List<TaskModel> _mockTasks = [
    TaskModel(
      id: '1',
      title: 'Complete Flutter project',
      description: 'Build a task manager app with Flutter',
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    TaskModel(
      id: '2',
      title: 'Review code',
      description: 'Review pull requests from the team',
      isCompleted: true,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      completedAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    TaskModel(
      id: '3',
      title: 'Update documentation',
      description: 'Add API documentation for new endpoints',
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    TaskModel(
      id: '4',
      title: 'Fix bugs',
      description: 'Resolve reported issues from testing',
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    TaskModel(
      id: '5',
      title: 'Prepare presentation',
      description: 'Create slides for project demo',
      isCompleted: true,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      completedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  /// Fetches all tasks from the backend.
  ///
  /// Returns a list of [TaskModel] objects.
  Future<List<TaskModel>> fetchTasks() async {
    developer.log('Fetching tasks', name: 'TaskRepository');

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 600));

    developer.log(
      'Fetched ${_mockTasks.length} tasks',
      name: 'TaskRepository',
    );

    // Return a copy of the list
    return List.from(_mockTasks);
  }

  /// Creates a new task.
  ///
  /// Returns the created [TaskModel] with generated ID.
  Future<TaskModel> createTask({
    required String title,
    required String description,
  }) async {
    developer.log('Creating new task: $title', name: 'TaskRepository');

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      isCompleted: false,
      createdAt: DateTime.now(),
    );

    _mockTasks.insert(0, newTask);

    developer.log('Task created with ID: ${newTask.id}', name: 'TaskRepository');

    return newTask;
  }

  /// Updates an existing task.
  ///
  /// Returns the updated [TaskModel].
  Future<TaskModel> updateTask(TaskModel task) async {
    developer.log('Updating task: ${task.id}', name: 'TaskRepository');

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));

    final index = _mockTasks.indexWhere((t) => t.id == task.id);

    if (index == -1) {
      throw Exception('Task not found');
    }

    _mockTasks[index] = task;

    developer.log('Task updated: ${task.id}', name: 'TaskRepository');

    return task;
  }

  /// Toggles the completion status of a task.
  ///
  /// Returns the updated [TaskModel].
  Future<TaskModel> toggleTaskCompletion(String taskId) async {
    developer.log('Toggling task completion: $taskId', name: 'TaskRepository');

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    final index = _mockTasks.indexWhere((t) => t.id == taskId);

    if (index == -1) {
      throw Exception('Task not found');
    }

    final task = _mockTasks[index];
    final updatedTask = task.copyWith(
      isCompleted: !task.isCompleted,
      completedAt: !task.isCompleted ? DateTime.now() : null,
    );

    _mockTasks[index] = updatedTask;

    developer.log(
      'Task ${updatedTask.id} is now ${updatedTask.isCompleted ? "completed" : "incomplete"}',
      name: 'TaskRepository',
    );

    return updatedTask;
  }

  /// Deletes a task by ID.
  ///
  /// Returns true if deletion was successful.
  Future<bool> deleteTask(String taskId) async {
    developer.log('Deleting task: $taskId', name: 'TaskRepository');

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));

    final initialLength = _mockTasks.length;
    _mockTasks.removeWhere((t) => t.id == taskId);

    final deleted = _mockTasks.length < initialLength;

    if (deleted) {
      developer.log('Task deleted: $taskId', name: 'TaskRepository');
    } else {
      developer.log(
        'Task not found: $taskId',
        name: 'TaskRepository',
        level: 900,
      );
    }

    return deleted;
  }
}

