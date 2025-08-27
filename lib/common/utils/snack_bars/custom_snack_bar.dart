import 'package:flutter/material.dart';

import '../../keys/app_keys.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_text_widgets.dart';

class Snack {
  static void _show({required String title, required Color color}) {
    AppKeys.scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        backgroundColor: color,
        content: TextPop16W500(title, color: AppColors.white),
      ),
    );
  }

  static void success(String title) {
    _show(title: title, color: AppColors.green);
  }

  static void error(String title) {
    _show(title: title, color: AppColors.red);
  }
}
