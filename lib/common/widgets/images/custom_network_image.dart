import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_geometry.dart';
import 'custom_network_image_placeholder.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
  });

  final String imageUrl;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final BorderRadius? borderRadius;
  final GestureTapCallback? onTap;
  final GestureTapCallback? onLongPress;
  final GestureTapCallback? onDoubleTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = this.borderRadius ?? AppBorderRadius.a5;
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      onDoubleTap: onDoubleTap,
      borderRadius: borderRadius,
      child: ClipRRect(
        borderRadius: borderRadius,
        child: CachedNetworkImage(
          fit: fit,
          height: height,
          width: width,
          imageUrl: imageUrl,
          placeholder: (context, url) {
            return const CustomNetworkImagePlaceholder();
          },
          errorWidget: (context, url, error) {
            return Container(
              color: AppColors.lightGrey,
              child: const Icon(
                Icons.broken_image_rounded,
                color: AppColors.grey,
              ),
            );
          },
        ),
      ),
    );
  }
}
