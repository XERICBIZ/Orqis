import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orqis/navigation/scaffold_with_nav.dart';
import 'package:orqis/features/auth/screens/splash_screen.dart';
import 'package:orqis/features/auth/screens/welcome_screen.dart';
import 'package:orqis/features/auth/screens/login_screen.dart';
import 'package:orqis/features/auth/screens/create_account_screen.dart';
import 'package:orqis/features/home/home_screen.dart';
import 'package:orqis/features/history/history_screen.dart';
import 'package:orqis/features/settings/settings_screen.dart';
import 'package:orqis/features/settings/screens/personal_info_screen.dart';
import 'package:orqis/features/settings/screens/abha_id_screen.dart';
import 'package:orqis/features/settings/screens/privacy_security_screen.dart';
import 'package:orqis/features/camera/screens/camera_scan_screen.dart';
import 'package:orqis/features/preview/screens/image_preview_screen.dart';
import 'package:orqis/features/analyzing/screens/analyzing_screen.dart';
import 'package:orqis/features/assessment/models/assessment_result.dart';
import 'package:orqis/features/result/screens/assessment_result_screen.dart';

// ── Transition helpers ────────────────────────────────────────────────────

/// Gentle crossfade — used for tab switches and splash.
Page<T> _fadePage<T>({required LocalKey key, required Widget child}) {
  return CustomTransitionPage<T>(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 320),
    reverseTransitionDuration: const Duration(milliseconds: 240),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    },
  );
}

/// Slide up from bottom — used for auth screens (welcome / login / signup).
Page<T> _slideUpPage<T>({required LocalKey key, required Widget child}) {
  return CustomTransitionPage<T>(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 380),
    reverseTransitionDuration: const Duration(milliseconds: 280),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slide = Tween<Offset>(
        begin: const Offset(0, 0.06),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
      final fade = CurvedAnimation(parent: animation, curve: Curves.easeOut);
      return FadeTransition(
        opacity: fade,
        child: SlideTransition(position: slide, child: child),
      );
    },
  );
}

/// Slide from right — used for push screens (camera, preview, result).
Page<T> _slideRightPage<T>({required LocalKey key, required Widget child}) {
  return CustomTransitionPage<T>(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 350),
    reverseTransitionDuration: const Duration(milliseconds: 260),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slide = Tween<Offset>(
        begin: const Offset(0.06, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
      final fade = CurvedAnimation(parent: animation, curve: Curves.easeOut);
      return FadeTransition(
        opacity: fade,
        child: SlideTransition(position: slide, child: child),
      );
    },
  );
}

// ── Placeholder ───────────────────────────────────────────────────────────

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }
}

// ── Router ────────────────────────────────────────────────────────────────

final _rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    navigatorKey: _rootNavigatorKey,
    routes: [
      // ── Splash ──────────────────────────────────────────────────────────
      GoRoute(
        path: '/splash',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) =>
            _fadePage(key: state.pageKey, child: const SplashScreen()),
      ),

      // ── Auth ─────────────────────────────────────────────────────────────
      GoRoute(
        path: '/welcome',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) =>
            _slideUpPage(key: state.pageKey, child: const WelcomeScreen()),
      ),
      GoRoute(
        path: '/login',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) =>
            _slideUpPage(key: state.pageKey, child: const LoginScreen()),
      ),
      GoRoute(
        path: '/signup',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) =>
            _slideUpPage(key: state.pageKey, child: const CreateAccountScreen()),
      ),

      // ── Authenticated Shell ───────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNav(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                pageBuilder: (context, state) =>
                    _fadePage(key: state.pageKey, child: const HomeScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/blogs',
                pageBuilder: (context, state) => _fadePage(
                  key: state.pageKey,
                  child: const PlaceholderScreen(title: 'Blogs'),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                pageBuilder: (context, state) =>
                    _fadePage(key: state.pageKey, child: const HistoryScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                pageBuilder: (context, state) =>
                    _fadePage(key: state.pageKey, child: const SettingsScreen()),
              ),
            ],
          ),
        ],
      ),

      // ── Push screens ─────────────────────────────────────────────────────
      GoRoute(
        path: '/camera',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) =>
            _slideRightPage(key: state.pageKey, child: const CameraScanScreen()),
      ),
      GoRoute(
        path: '/preview',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) {
          final imagePath = state.extra as String?;
          return _slideRightPage(
            key: state.pageKey,
            child: ImagePreviewScreen(imagePath: imagePath),
          );
        },
      ),
      GoRoute(
        path: '/analyzing',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) {
          final imagePath = state.extra as String?;
          return _slideRightPage(
            key: state.pageKey,
            child: AnalyzingScreen(imagePath: imagePath),
          );
        },
      ),
      GoRoute(
        path: '/result',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) {
          final result = state.extra as AssessmentResult?;
          return _slideRightPage(
            key: state.pageKey,
            child: AssessmentResultScreen(result: result),
          );
        },
      ),
      GoRoute(
        path: '/profile/personal-info',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) =>
            _slideRightPage(key: state.pageKey, child: const PersonalInfoScreen()),
      ),
      GoRoute(
        path: '/profile/abha-id',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) =>
            _slideRightPage(key: state.pageKey, child: const AbhaIdScreen()),
      ),
      GoRoute(
        path: '/profile/privacy',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) =>
            _slideRightPage(key: state.pageKey, child: const PrivacySecurityScreen()),
      ),
    ],
  );
}

