import 'package:assignment/features/base_view/views/base_view.dart';
import 'package:assignment/features/home_view/views/home_view.dart';
import 'package:assignment/features/page_not_found/views/page_not_found_view.dart';
import 'package:assignment/routes/base_routes.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../common/keys/app_keys.dart';

import 'transition/page_transition.dart';

final routerConfigProvider = Provider.autoDispose<GoRouter>((ref) {
  return GoRouter(
    initialLocation: HomeView.path,
    navigatorKey: AppKeys.navigatorKey,
    routes: [...BaseRoutes.routes],
    errorPageBuilder: (context, state) {
      return const MaterialPage(child: PageNotFoundView());
    },
    redirect: (context, state) {
      return null;
    },
  );
});

class CustomGoRoute extends GoRoute {
  CustomGoRoute({
    required super.path,
    required super.name,
    required Widget Function(GoRouterState state) pageBuilder,
    super.redirect,
    super.parentNavigatorKey,
    super.routes,
  }) : super(
         pageBuilder: (context, state) {
           return PageTransition(key: state.pageKey, child: pageBuilder(state));
         },
       );
}
