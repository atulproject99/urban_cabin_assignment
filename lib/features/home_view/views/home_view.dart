import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  static const String path = '/home';
  static const String name = 'home';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: TextPop16W700('Home view', color: AppColors.white)),
    );
  }
}
