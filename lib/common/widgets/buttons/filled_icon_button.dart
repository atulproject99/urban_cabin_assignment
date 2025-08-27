import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../../theme/app_geometry.dart';
import '../images/custom_svg_image.dart';

class FilledIconButton extends StatelessWidget {
  const FilledIconButton({super.key, required this.imagePath, this.onTap});

  final String imagePath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PhysicalModel(
      color: AppColors.grey,
      borderRadius: AppBorderRadius.a5,
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: AppSize.size25,
          width: AppSize.size25,
          decoration: const BoxDecoration(
            color: AppColors.blue,
            borderRadius: AppBorderRadius.a5,
          ),
          child: UnconstrainedBox(
            child: CustomSvgImage(
              imagePath: imagePath,
              color: AppColors.white,
              size: AppSize.size15,
            ),
          ),
        ),
      ),
    );
  }
}
