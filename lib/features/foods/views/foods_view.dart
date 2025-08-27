import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';

class FoodsView extends StatelessWidget {
  const FoodsView({super.key});
  static const String path = '/foods';
  static const String name = 'foods';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextPop16W700('Restaurant view', color: AppColors.white),
      ),
    );
  }
}
