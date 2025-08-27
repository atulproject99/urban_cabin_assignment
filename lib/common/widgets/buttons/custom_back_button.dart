import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'custom_outlined_button.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key, this.onTap, this.color = AppColors.black});

  final GestureTapCallback? onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedButton(
      onTap: onTap,
      icon: Icons.arrow_back_ios_rounded,
      color: color,
    );
  }
}
