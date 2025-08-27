import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_font_size.dart';
import '../custom_shimmer_widget.dart';
import 'custom_svg_image.dart';

class CustomNetworkImagePlaceholder extends StatelessWidget {
  const CustomNetworkImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.lightGrey,
      child: CustomShimmerWidget(
        baseColor: Colors.grey.shade400,
        child: UnconstrainedBox(
          child: CustomSvgImage(imagePath: '', size: AppSize.size40),
        ),
      ),
    );
  }
}
