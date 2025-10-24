import 'package:flutter/widgets.dart';

import '../../presentation/providers/auth_provider.dart';
import '../../presentation/providers/task_provider.dart';
import '../../presentation/providers/theme_provider.dart';

/// Widget that provides access to app-level providers.
///
/// This is made public so it can be accessed by extensions.
class AppProviders extends InheritedWidget {
  /// Creates an [AppProviders] widget.
  const AppProviders({
    required this.authProvider,
    required this.taskProvider,
    required this.themeProvider,
    required super.child,
    super.key,
  });

  /// Authentication provider instance.
  final AuthProvider authProvider;

  /// Task provider instance.
  final TaskProvider taskProvider;

  /// Theme provider instance.
  final ThemeProvider themeProvider;

  /// Returns the nearest [AppProviders] instance from the widget tree.
  static AppProviders of(BuildContext context) {
    final AppProviders? result =
        context.dependOnInheritedWidgetOfExactType<AppProviders>();
    assert(result != null, 'No AppProviders found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(AppProviders oldWidget) {
    return authProvider != oldWidget.authProvider ||
        taskProvider != oldWidget.taskProvider ||
        themeProvider != oldWidget.themeProvider;
  }
}

/// Extension for easy provider access throughout the app.
extension BuildContextProviders on BuildContext {
  /// Returns the [AuthProvider] instance.
  AuthProvider get authProvider => AppProviders.of(this).authProvider;

  /// Returns the [TaskProvider] instance.
  TaskProvider get taskProvider => AppProviders.of(this).taskProvider;

  /// Returns the [ThemeProvider] instance.
  ThemeProvider get themeProvider => AppProviders.of(this).themeProvider;
}

