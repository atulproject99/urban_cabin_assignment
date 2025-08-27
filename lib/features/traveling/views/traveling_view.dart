import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';

class TravelingView extends StatelessWidget {
  const TravelingView({super.key});
  static const String path = '/traveling';
  static const String name = 'traveling';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextPop16W700('Traveling view', color: AppColors.white),
      ),
    );
  }
}
