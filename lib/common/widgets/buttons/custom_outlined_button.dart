import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../../theme/app_geometry.dart';

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton({
    super.key,
    this.onTap,
    required this.icon,
    this.iconSize,
    this.color = AppColors.black,
  });

  final GestureTapCallback? onTap;
  final IconData icon;
  final double? iconSize;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppBorderRadius.a5,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.a5,
          border: Border.all(width: 1.2, color: color),
        ),
        padding: AppEdgeInsets.a5,
        child: Icon(icon, size: iconSize ?? AppSize.size12, color: color),
      ),
    );
  }
}
