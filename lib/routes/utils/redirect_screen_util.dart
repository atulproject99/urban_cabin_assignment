import 'package:assignment/routes/app_routes.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final redirectScreenUtil = AutoDisposeNotifierProvider<_Notifier, void>(
  _Notifier.new,
);

class _Notifier extends AutoDisposeNotifier {
  @override
  build() {}

  GoRouter get _routerConfig => ref.read(routerConfigProvider);

  void loginView() {}
}
