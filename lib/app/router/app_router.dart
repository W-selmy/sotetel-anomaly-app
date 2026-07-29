import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_shell.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.dashboard,
    routes: [
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (context, state) => const HomeShellPage(),
      ),
    ],
  );
}
