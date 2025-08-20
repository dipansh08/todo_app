import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart'; // Your task model

class TaskProvider extends ChangeNotifier {
  static const String _boxName = 'tasks';
  Box<Task>? _taskBox;
  List<Task> _tasks = [];
  bool _isLoading = false;

  // Getters
  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  
  // Get completed and pending tasks
  List<Task> get completedTasks => _tasks.where((task) => task.isCompleted).toList();
  List<Task> get pendingTasks => _tasks.where((task) => !task.isCompleted).toList();
  
  // Statistics
  int get totalTasks => _tasks.length;
  int get completedCount => completedTasks.length;
  int get pendingCount => pendingTasks.length;

  // Initialize Hive and load tasks
  Future<void> initializeHive() async {
    try {
      _setLoading(true);
      
      // Initialize Hive
      await Hive.initFlutter();
      
      // Register adapters
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(TaskAdapter());
      }
      if (!Hive.isAdapterRegistered(1)) {
        Hive.registerAdapter(TaskPriorityAdapter());
      }
      
      // Open box
      _taskBox = await Hive.openBox<Task>(_boxName);
      
      // Load existing tasks
      await loadTasks();
      
    } catch (e) {
      debugPrint('Error initializing Hive: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Load tasks from Hive
  Future<void> loadTasks() async {
    if (_taskBox == null) return;
    
    try {
      _tasks = _taskBox!.values.toList();
      // Sort by creation date (newest first)
      _tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading tasks: $e');
    }
  }

  // Add a new task
  Future<void> addTask({
    required String title,
    String? description,
    DateTime? dueDate,
    TaskPriority priority = TaskPriority.none,
    String? category,
  }) async {
    if (_taskBox == null || title.trim().isEmpty) return;

    try {
      final task = Task(
        id: const Uuid().v4(),
        title: title.trim(),
        description: description?.trim(),
        dueDate: dueDate,
        priority: priority,
        category: category,
      );

      await _taskBox!.put(task.id, task);
      await loadTasks(); // Refresh the list
    } catch (e) {
      debugPrint('Error adding task: $e');
    }
  }

  // Update an existing task
  Future<void> updateTask(Task updatedTask) async {
    if (_taskBox == null) return;

    try {
      await _taskBox!.put(updatedTask.id, updatedTask);
      await loadTasks(); // Refresh the list
    } catch (e) {
      debugPrint('Error updating task: $e');
    }
  }

  // Toggle task completion status
  Future<void> toggleTaskCompletion(String taskId) async {
    if (_taskBox == null) return;

    try {
      final task = _taskBox!.get(taskId);
      if (task != null) {
        final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
        await _taskBox!.put(taskId, updatedTask);
        await loadTasks();
      }
    } catch (e) {
      debugPrint('Error toggling task completion: $e');
    }
  }

  // Delete a task
  Future<void> deleteTask(String taskId) async {
    if (_taskBox == null) return;

    try {
      await _taskBox!.delete(taskId);
      await loadTasks();
    } catch (e) {
      debugPrint('Error deleting task: $e');
    }
  }

  // Delete all completed tasks
  Future<void> clearCompletedTasks() async {
    if (_taskBox == null) return;

    try {
      final completedTaskIds = completedTasks.map((task) => task.id).toList();
      for (String id in completedTaskIds) {
        await _taskBox!.delete(id);
      }
      await loadTasks();
    } catch (e) {
      debugPrint('Error clearing completed tasks: $e');
    }
  }

  // Get task by ID
  Task? getTaskById(String id) {
    if (_taskBox == null) return null;
    return _taskBox!.get(id);
  }

  // Search tasks
  List<Task> searchTasks(String query) {
    if (query.trim().isEmpty) return _tasks;
    
    final lowercaseQuery = query.toLowerCase().trim();
    return _tasks.where((task) {
      return task.title.toLowerCase().contains(lowercaseQuery) ||
             (task.description?.toLowerCase().contains(lowercaseQuery) ?? false);
    }).toList();
  }

  // Filter tasks by completion status
  List<Task> getTasksByStatus({bool? isCompleted}) {
    if (isCompleted == null) return _tasks;
    return _tasks.where((task) => task.isCompleted == isCompleted).toList();
  }

  // Helper method to set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Close Hive box when provider is disposed
  @override
  void dispose() {
    _taskBox?.close();
    super.dispose();
  }
}