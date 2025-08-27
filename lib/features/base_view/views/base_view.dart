import 'dart:developer';

import 'package:assignment/common/enums/bottom_menu_enums.dart';
import 'package:assignment/features/ask_ai/views/ask_ai_view.dart';
import 'package:assignment/features/base_view/widgets/custom_bottom_navigation.dart';
import 'package:assignment/features/cards/views/cards_views.dart';
import 'package:assignment/features/foods/views/foods_view.dart';
import 'package:assignment/features/home_view/views/home_view.dart';
import 'package:assignment/features/traveling/views/traveling_view.dart';
import 'package:assignment/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BaseView extends ConsumerWidget {
  const BaseView({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: child),

            /// Bottom navigation
            CustomBottomNavigation(
              onMenuSelected: (menu) {
                log("select menu ${menu.path}");
                switch (menu) {
                  case BottomMenuEnums.home:
                    ref.read(routerConfigProvider).goNamed(HomeView.name);
                    break;
                  case BottomMenuEnums.restaurant:
                    ref.read(routerConfigProvider).goNamed(FoodsView.name);
                    break;
                  case BottomMenuEnums.askAi:
                    ref.read(routerConfigProvider).goNamed(AskAiView.name);
                    break;
                  case BottomMenuEnums.paymentCard:
                    ref.read(routerConfigProvider).goNamed(CardsView.name);
                  case BottomMenuEnums.traveling:
                    ref.read(routerConfigProvider).goNamed(TravelingView.name);
                    break;
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
