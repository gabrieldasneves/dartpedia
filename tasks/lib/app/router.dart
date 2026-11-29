import 'package:go_router/go_router.dart';
import 'package:tasks/features/auth/presentation/login_page.dart';
import 'package:tasks/features/settings/presentation/settings_page.dart';
import 'package:tasks/features/tasks/presentation/tasks_page.dart';

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(
      path: '/tasks',
      builder: (context, state) => const TasksPage(),
      routes: [
        GoRoute(
          path: 'settings',
          builder: (context, state) => const SettingsPage(),
        ),
      ],
    ),
  ],
);
