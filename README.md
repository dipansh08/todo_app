# 📝 Flutter Todo List App

A modern, feature-rich todo list application built with Flutter. Clean, intuitive design with powerful task management capabilities and room for future enhancements.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

## ✨ Features

### Core Features (MVP)
- ✅ **Add & Edit Tasks** - Create tasks with title, description, due date, and priority
- ✅ **Task Management** - Mark tasks complete, edit, or delete
- ✅ **Persistent Storage** - Your tasks are saved locally using Hive
- ✅ **Statistics Dashboard** - See total, pending, and completed task counts
- ✅ **Due Date Management** - Visual indicators for overdue, today, and upcoming tasks
- ✅ **Priority System** - Set task priorities (None, Low, Medium, High) with color coding
- ✅ **Smart Date Display** - Shows "Today", "Tomorrow", "Yesterday" for better UX
- ✅ **Bulk Actions** - Clear all completed tasks at once
- ✅ **Form Validation** - Proper input validation and character limits

### Future-Ready Architecture
- 🔮 **Categories/Lists** - Infrastructure ready for Work/Personal organization
- 🔮 **Search Functionality** - Search method implemented in provider
- 🔮 **Notifications** - Model supports reminders and notification scheduling
- 🔮 **Themes** - Easy to extend for dark/light mode toggle
- 🔮 **Widgets** - Prepared for Android home screen widgets
- 🔮 **Export/Import** - JSON serialization methods included

## 🏗️ Tech Stack

### Core Framework
- **Flutter SDK** - Cross-platform mobile app framework
- **Dart** - Programming language

### State Management
- **Provider** (^6.1.1) - State management solution
  - `ChangeNotifier` for reactive state updates
  - `Consumer` widgets for efficient rebuilds

### Local Storage
- **Hive** (^2.2.3) - Lightweight, fast NoSQL database
- **Hive Flutter** (^1.1.0) - Flutter integration for Hive
- **Type Adapters** - Custom serialization for Task and TaskPriority models

### Development Tools
- **Hive Generator** (^2.0.1) - Code generation for Hive adapters
- **Build Runner** (^2.4.7) - Build system for code generation

### Utilities
- **UUID** (^4.2.1) - Unique identifier generation for tasks

### UI/UX Components
- **Material Design 3** - Modern Material Design components
- **Cupertino Widgets** - iOS-style date/time pickers
- **Custom Widgets** - Priority selectors, statistics cards
- **Responsive Design** - Adaptive layouts for different screen sizes

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone http://github.com/dipansh08/todo_app
   cd flutter_todo_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── main.dart                # App entry point and provider setup
├── models/
│   ├── task.dart            # Task model with Hive annotations
│   └── task.g.dart          # Generated Hive adapter
├── providers/
│   └── TaskProvider.dart    # State management and business logic
├── screens/
│   ├── home.dart            # Main task list screen
│   └── taskscreen.dart      # Task creation/editing form
└── widgets/                 # Custom reusable widgets (future)
```

## 🔧 Architecture Overview

### State Management Pattern
- **Provider** manages application state
- **TaskProvider** handles all CRUD operations
- **Consumer** widgets listen to state changes
- Separation of UI and business logic

### Data Flow
1. **UI Action** → User interacts with interface
2. **Provider Method** → TaskProvider processes the action
3. **Hive Storage** → Data persisted locally
4. **State Update** → Provider notifies listeners
5. **UI Rebuild** → Consumer widgets rebuild automatically

### Database Schema
```dart
Task {
  String id              // Unique identifier
  String title           // Task title (required)
  String? description    // Optional description
  bool isCompleted       // Completion status
  DateTime createdAt     // Creation timestamp
  DateTime? dueDate      // Optional due date with time
  TaskPriority priority  // Priority level (enum)
  String? category       // Future: category classification
  bool hasReminder       // Future: reminder enabled
  DateTime? reminderDateTime // Future: reminder time
}
```

## 🎨 UI Components

### Home Screen
- **App Bar** with title and menu actions
- **Statistics Card** showing task metrics
- **Task List** with interactive items
- **Floating Action Button** for quick task addition
- **Empty State** with helpful messaging

### Task Items
- **Checkbox** for completion toggle
- **Priority Indicator** (colored dot)
- **Due Date** with smart formatting and color coding
- **Context Menu** for edit/delete actions
- **Strike-through** styling for completed tasks

### Add/Edit Screen
- **Form Validation** with real-time feedback
- **Character Counters** for title and description
- **Date/Time Picker** integration
- **Priority Selector** with visual feedback
- **Save/Update Button** with loading states

## 🔜 Planned Features

### Phase 2: Enhanced Organization
- [ ] **Categories/Lists** - Separate tasks into Work, Personal, etc.
- [ ] **Search & Filter** - Find tasks quickly with search bar
- [ ] **Sorting Options** - Sort by date, priority, completion status

### Phase 3: Smart Features
- [ ] **Reminders & Notifications** - Set alerts for important tasks
- [ ] **Dark/Light Theme** - Toggle between themes
- [ ] **Task Templates** - Quick task creation from templates

### Phase 4: Advanced Features
- [ ] **Android Widgets** - Home screen widgets using Glance
- [ ] **Data Export/Import** - Backup and restore functionality
- [ ] **Task Statistics** - Analytics and productivity insights
- [ ] **Recurring Tasks** - Support for repeating tasks

## 🛠️ Development Guidelines

### Adding New Features
1. **Model Changes** - Update Task model if needed
2. **Provider Methods** - Add business logic to TaskProvider
3. **UI Components** - Create new screens/widgets
4. **Testing** - Test thoroughly on different devices

### Code Conventions
- Follow Flutter/Dart style guidelines
- Use meaningful variable and function names
- Comment complex business logic
- Handle errors gracefully with try-catch blocks
- Use const constructors where possible for performance

## 📱 Supported Platforms

- ✅ **Android** (API level 21+)
- ✅ **iOS** (iOS 11.0+)
- 🔮 **Web** (future consideration)
- 🔮 **Desktop** (future consideration)



## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Hive team for the efficient local database
- Provider package maintainers
- Material Design team for UI guidelines

---

**Built by Dipansh with ❤️ using Flutter**# todo_app
 
