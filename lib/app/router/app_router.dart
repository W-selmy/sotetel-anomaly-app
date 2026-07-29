import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/auth_gate.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.dashboard,
    routes: [
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (context, state) => const AuthGate(),
      ),
    ],
  );
}
