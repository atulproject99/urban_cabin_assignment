import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';

class ComingSoonView extends StatelessWidget {
  const ComingSoonView({super.key});
  static const String path = '/coming-soon';
  static const String name = 'coming-soon';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextPop16W700('Coming soon view', color: AppColors.white),
      ),
    );
  }
}
