import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../home/presentation/pages/home_shell.dart';
import '../providers/auth_provider.dart';
import 'first_admin_page.dart';
import 'login_page.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);

    return auth.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48),
                const SizedBox(height: 16),
                const Text('Impossible d’initialiser l’application.'),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => ref.invalidate(authControllerProvider),
                  child: const Text('Réessayer'),
                ),
              ],
            ),
          ),
        ),
      ),
      data: (snapshot) {
        if (!snapshot.hasUsers) {
          return const FirstAdminPage();
        }
        if (!snapshot.isAuthenticated) {
          return const LoginPage();
        }
        return const HomeShellPage();
      },
    );
  }
}
