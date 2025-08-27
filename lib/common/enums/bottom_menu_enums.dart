import 'package:assignment/common/constants/image_path_constants.dart';
import 'package:assignment/features/ask_ai/views/ask_ai_view.dart';
import 'package:assignment/features/cards/views/cards_views.dart';
import 'package:assignment/features/foods/views/foods_view.dart';
import 'package:assignment/features/home_view/views/home_view.dart';
import 'package:assignment/features/traveling/views/traveling_view.dart';

enum BottomMenuEnums {
  home(title: 'Home', iconPath: SVGImages.homeIcon, path: HomeView.path),
  traveling(
    title: 'Traveling',
    iconPath: SVGImages.travelingIcon,
    path: TravelingView.path,
  ),
  askAi(title: 'Ask AI', iconPath: SVGImages.askAiIcon, path: AskAiView.path),
  restaurant(
    title: 'Foods',
    iconPath: SVGImages.restaurantIcon,
    path: FoodsView.path,
  ),
  paymentCard(
    title: 'Cards',
    iconPath: SVGImages.paymentIcon,
    path: CardsView.path,
  );

  final String title;
  final String iconPath;
  final String path;

  const BottomMenuEnums({
    required this.title,
    required this.iconPath,
    required this.path,
  });
}
