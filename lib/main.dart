import 'package:assignment/common/widgets/custom_screenutil.dart';
import 'package:assignment/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'common/constants/duration_constants.dart';
import 'common/keys/app_keys.dart';
import 'common/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routerConfig = ref.watch(routerConfigProvider);

    return CustomScreenUtil(
      builder: (context) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          themeAnimationCurve: Curves.easeInOut,
          themeAnimationDuration: DurationConstants.ms400,
          scaffoldMessengerKey: AppKeys.scaffoldMessengerKey,
          routerConfig: routerConfig,
          title: "Assignment",
          theme: AppTheme.lightTheme,

          builder: (context, widget) {
            return ScrollConfiguration(
              behavior: const _ScrollBehaviorModified(),
              child: widget!,
            );
          },
        );
      },
    );
  }
}

class _ScrollBehaviorModified extends ScrollBehavior {
  ///Defines scroll behavior for whole app!
  const _ScrollBehaviorModified();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }
}
