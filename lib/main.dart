import 'package:flutter/material.dart';

import 'core/providers/app_provider_extension.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/task_repository.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/task_provider.dart';
import 'presentation/providers/theme_provider.dart';

void main() {
  runApp(const TaskManagerApp());
}

/// Root widget of the Task Manager application.
class TaskManagerApp extends StatefulWidget {
  const TaskManagerApp({super.key});

  @override
  State<TaskManagerApp> createState() => _TaskManagerAppState();
}

class _TaskManagerAppState extends State<TaskManagerApp> {
  // Repositories
  late final AuthRepository _authRepository;
  late final TaskRepository _taskRepository;

  // Providers
  late final AuthProvider _authProvider;
  late final TaskProvider _taskProvider;
  late final ThemeProvider _themeProvider;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  void _initializeApp() {
    // Initialize repositories
    _authRepository = AuthRepository();
    _taskRepository = TaskRepository();

    // Initialize providers
    _authProvider = AuthProvider(authRepository: _authRepository);
    _taskProvider = TaskProvider(taskRepository: _taskRepository);
    _themeProvider = ThemeProvider();
  }

  @override
  void dispose() {
    _authProvider.dispose();
    _taskProvider.dispose();
    _themeProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeProvider,
      builder: (context, _) {
        return AppProviders(
          authProvider: _authProvider,
          taskProvider: _taskProvider,
          themeProvider: _themeProvider,
          child: MaterialApp.router(
            title: 'Task Manager',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: _themeProvider.themeMode,
            routerConfig: AppRouter.createRouter(_authProvider),
          ),
        );
      },
    );
  }
}

