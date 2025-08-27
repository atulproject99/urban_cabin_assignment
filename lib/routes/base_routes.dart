import 'package:assignment/features/ask_ai/views/ask_ai_view.dart';
import 'package:assignment/features/base_view/views/base_view.dart';
import 'package:assignment/features/cards/views/cards_views.dart';
import 'package:assignment/features/comming_soon/views/coming_soon_view.dart';
import 'package:assignment/features/foods/views/foods_view.dart';
import 'package:assignment/features/home_view/views/home_view.dart';
import 'package:assignment/features/traveling/views/traveling_view.dart';
import 'package:assignment/routes/app_routes.dart';
import 'package:assignment/routes/transition/page_transition.dart';
import 'package:go_router/go_router.dart';

class BaseRoutes {
  static final List<RouteBase> routes = [
    ShellRoute(
      pageBuilder: (context, state, child) {
        return PageTransition(
          key: state.pageKey,
          child: BaseView(child: child),
        );
      },
      routes: <RouteBase>[
        CustomGoRoute(
          path: HomeView.path,
          name: HomeView.name,
          pageBuilder: (state) => const HomeView(),
        ),
        CustomGoRoute(
          path: AskAiView.path,
          name: AskAiView.name,
          pageBuilder: (state) => const AskAiView(),
        ),
        CustomGoRoute(
          path: TravelingView.path,
          name: TravelingView.name,
          pageBuilder: (state) => const TravelingView(),
        ),
        CustomGoRoute(
          path: FoodsView.path,
          name: FoodsView.name,
          pageBuilder: (state) => const FoodsView(),
        ),
        CustomGoRoute(
          path: CardsView.path,
          name: CardsView.name,
          pageBuilder: (state) => const CardsView(),
        ),
        CustomGoRoute(
          path: ComingSoonView.path,
          name: ComingSoonView.name,
          pageBuilder: (state) => const ComingSoonView(),
        ),
      ],
    ),
  ];
}
