import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../theme/app_font_size.dart';

class CustomSvgImage extends StatelessWidget {
  const CustomSvgImage({
    super.key,
    required this.imagePath,
    this.onTap,
    this.size,
    this.isNetworkImage = false,
    this.color,
  });

  final String imagePath;
  final GestureTapCallback? onTap;
  final bool isNetworkImage;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child:
          isNetworkImage
              ? SvgPicture.network(
                imagePath,
                height: size ?? AppSize.size24,
                width: size ?? AppSize.size24,
                colorFilter:
                    color != null
                        ? ColorFilter.mode(color!, BlendMode.srcIn)
                        : null,
              )
              : SvgPicture.asset(
                imagePath,
                height: size ?? AppSize.size24,
                width: size ?? AppSize.size24,
                colorFilter:
                    color != null
                        ? ColorFilter.mode(color!, BlendMode.srcIn)
                        : null,
              ),
    );
  }
}
