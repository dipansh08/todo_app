import 'package:hive/hive.dart';
part 'task.g.dart';
@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  bool isCompleted;

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  DateTime? dueDate;

  @HiveField(6)
  TaskPriority priority;

  @HiveField(7)
  String? category; // For future categories feature

  @HiveField(8)
  bool hasReminder;

  @HiveField(9)
  DateTime? reminderDateTime;

  Task({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    DateTime? createdAt,
    this.dueDate,
    this.priority = TaskPriority.none,
    this.category,
    this.hasReminder = false,
    this.reminderDateTime,
  }) : createdAt = createdAt ?? DateTime.now();

  // Factory constructor for creating Task from JSON (useful for backup/restore)
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      isCompleted: json['isCompleted'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
      priority: TaskPriority.values[json['priority'] ?? 0],
      category: json['category'],
      hasReminder: json['hasReminder'] ?? false,
      reminderDateTime: json['reminderDateTime'] != null 
          ? DateTime.parse(json['reminderDateTime']) : null,
    );
  }

  // Convert Task to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'priority': priority.index,
      'category': category,
      'hasReminder': hasReminder,
      'reminderDateTime': reminderDateTime?.toIso8601String(),
    };
  }

  // Copy with method for easy updates
  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? dueDate,
    TaskPriority? priority,
    String? category,
    bool? hasReminder,
    DateTime? reminderDateTime,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      hasReminder: hasReminder ?? this.hasReminder,
      reminderDateTime: reminderDateTime ?? this.reminderDateTime,
    );
  }
}

@HiveType(typeId: 1)
enum TaskPriority {
  @HiveField(0)
  none,
  
  @HiveField(1)
  low,
  
  @HiveField(2)
  medium,
  
  @HiveField(3)
  high,
}

// Extension to get display properties for priorities
extension TaskPriorityExtension on TaskPriority {
  String get displayName {
    switch (this) {
      case TaskPriority.none:
        return 'None';
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }

  // Colors for priority indicators (you can customize these)
  int get colorValue {
    switch (this) {
      case TaskPriority.none:
        return 0xFF9E9E9E; // Grey
      case TaskPriority.low:
        return 0xFF4CAF50; // Green
      case TaskPriority.medium:
        return 0xFFFF9800; // Orange
      case TaskPriority.high:
        return 0xFFF44336; // Red
    }
  }
}