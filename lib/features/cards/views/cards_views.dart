import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';

class CardsView extends StatelessWidget {
  const CardsView({super.key});
  static const String path = '/card-soon';
  static const String name = 'card-soon';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextPop16W700('Payment view', color: AppColors.white),
      ),
    );
  }
}
