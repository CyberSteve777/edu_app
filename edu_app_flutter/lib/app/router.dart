import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../features/auth/presentation/login_page.dart';
import '../features/lms/presentation/course_detail_page.dart';
import '../features/lms/presentation/courses_list_page.dart';
import '../features/lms/presentation/dashboard_page.dart';
import '../features/lms/presentation/lms_shell.dart';
import '../main.dart';
import 'router_refresh_stream.dart';

class _InvalidCourseIdPage extends StatelessWidget {
  const _InvalidCourseIdPage();

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Invalid course id'));
  }
}

GoRouter createAppRouter() {
  final authRefresh = GoRouterRefreshListenable(client.auth.authInfoListenable);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: authRefresh,
    redirect: (context, state) {
      final authed = client.auth.isAuthenticated;
      final path = state.uri.path;
      if (!authed && path != '/login') {
        return '/login';
      }
      if (authed && path == '/login') {
        return '/dashboard';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      ShellRoute(
        builder: (context, state, child) => LmsShell(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardPage(),
          ),
          GoRoute(
            path: '/courses',
            builder: (context, state) => const CoursesListPage(),
          ),
          GoRoute(
            path: '/courses/:courseId',
            builder: (context, state) {
              final raw = state.pathParameters['courseId'] ?? '';
              final id = int.tryParse(raw);
              if (id == null || id <= 0) {
                return const _InvalidCourseIdPage();
              }
              return CourseDetailPage(courseId: id);
            },
          ),
        ],
      ),
    ],
  );
}
