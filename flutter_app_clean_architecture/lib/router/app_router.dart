import 'package:flutter/material.dart';
import 'package:flutter_app_clean_architecture/features/my_home_page.dart';
import 'package:flutter_app_clean_architecture/router/route_name.dart';
import 'package:flutter_app_clean_architecture/router/route_paths.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static GoRouter router = GoRouter(
    initialLocation: RoutePaths.home,
    observers: [HeroController(), RouteObserver<PageRoute>()],
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RoutePaths.home,
        name: RouteName.home,
        builder: (context, state) =>
            const MyHomePage(title: 'Flutter Demo Home Page'),
      ),
    ],
  );
}
