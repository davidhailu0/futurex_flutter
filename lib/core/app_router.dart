// lib/core/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/register_screen.dart';
import '../features/videos/presentation/home_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/videos/presentation/video_detail_screen.dart';

class AppRouter {
  static final _router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, __) => const RegisterScreen()),
      GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
      GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
      GoRoute(
        path: '/video/:id',
        builder: (context, state) =>
            VideoDetailScreen(videoId: int.parse(state.pathParameters['id']!)),
      ),
    ],
  );
  static RouterConfig<Object> get config => _router;
  static void goHome(BuildContext ctx) => ctx.go('/home');
}
