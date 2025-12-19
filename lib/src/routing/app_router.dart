import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_news_feed/src/screens/home_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const HomeScreen();
        },
      ),
    ],
  );
}
