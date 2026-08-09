import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cause_explorer/model/cause.dart';
import 'package:cause_explorer/view/screens/cause_list_screen.dart';
import 'package:cause_explorer/view/screens/cause_detail_screen.dart';

/// Router configuration using GoRouter.
final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const CauseListScreen(),
    ),
    GoRoute(
      path: '/cause/:id',
      name: 'cause_detail',
      builder: (context, state) {
        // Get cause from extra (passed via context.push) or create a default
        final cause = state.extra as Cause?;
        if (cause == null) {
          // Fallback: this shouldn't happen if navigation is done correctly
          return const Scaffold(
            body: Center(
              child: Text('Cause not found'),
            ),
          );
        }
        return CauseDetailScreen(cause: cause);
      },
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Page not found: ${state.location}'),
    ),
  ),
);
