import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/view/detail.dart';
import 'package:cause_explorer/view/explore.dart';
import 'package:cause_explorer/view/history.dart';
import 'package:cause_explorer/view/notification.dart';
import 'package:cause_explorer/view/splash.dart';
import 'package:cause_explorer/view/shell.dart';
import 'package:cause_explorer/view/support.dart';
import 'package:cause_explorer/view_model/auth_view_model.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

GoRouter createRouter(AuthViewModel authViewModel) => GoRouter(
  initialLocation: '/',
  refreshListenable: authViewModel,
  redirect: (context, state) {
    // Auth redirection remains inactive until the app has an auth destination.
    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const Shell(),
    ),
    GoRoute(
      path: '/explore',
      name: 'explore',
      builder: (context, state) => const ExploreScreen(),
    ),
    GoRoute(
      path: '/history',
      name: 'history',
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: '/notifications',
      name: 'notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: '/cause/:id',
      name: 'cause_detail',
      builder: (context, state) {
        final cause = state.extra as KindredCause?;
        if (cause == null) {
          return const Scaffold(body: Center(child: Text('Cause not found')));
        }
        return CauseDetailsScreen(cause: cause);
      },
    ),
    GoRoute(
      path: '/cause/:id/support',
      name: 'support',
      builder: (context, state) {
        final cause = state.extra as KindredCause?;
        if (cause == null) {
          return const Scaffold(body: Center(child: Text('Cause not found')));
        }
        return SupportScreen(cause: cause);
      },
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Page not found: ${state.path}'))),
);
