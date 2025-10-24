/// Task model representing a single task item.
class TaskModel {
  /// Creates a [TaskModel] instance.
  const TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
    this.completedAt,
  });

  /// Task unique identifier.
  final String id;

  /// Task title.
  final String title;

  /// Task description.
  final String description;

  /// Whether the task is completed.
  final bool isCompleted;

  /// Timestamp when task was created.
  final DateTime createdAt;

  /// Timestamp when task was completed (if applicable).
  final DateTime? completedAt;

  /// Creates a [TaskModel] from JSON data.
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      isCompleted: json['is_completed'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'] as String)
          : null,
    );
  }

  /// Converts this [TaskModel] to JSON format.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'is_completed': isCompleted,
      'created_at': createdAt.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
    };
  }

  /// Creates a copy of this [TaskModel] with the given fields replaced.
  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          description == other.description &&
          isCompleted == other.isCompleted &&
          createdAt == other.createdAt &&
          completedAt == other.completedAt;

  @override
  int get hashCode => Object.hash(
        id,
        title,
        description,
        isCompleted,
        createdAt,
        completedAt,
      );

  @override
  String toString() {
    return 'TaskModel(id: $id, title: $title, description: $description, '
        'isCompleted: $isCompleted, createdAt: $createdAt, '
        'completedAt: $completedAt)';
  }
}

