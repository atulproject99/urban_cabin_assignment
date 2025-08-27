import 'package:assignment/common/constants/image_path_constants.dart';
import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/theme/app_font_size.dart';
import 'package:assignment/common/theme/app_geometry.dart';
import 'package:assignment/common/theme/app_theme.dart';
import 'package:assignment/common/widgets/images/custom_svg_image.dart';
import 'package:assignment/common/widgets/text_form_fields/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class CustomChatSendField extends StatelessWidget {
  const CustomChatSendField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: AppBorderRadius.a50,
      ),
      padding: AppEdgeInsets.a10,
      child: Row(
        spacing: AppSize.size10,
        children: [
          Expanded(
            child: CustomTextFormField(
              hintText: 'Search stays by chatting...',
              cursorColor: AppColors.white,
              style: AppTheme.w500(fontSize: 18, color: AppColors.white),
            ),
          ),
          _CustomSendIcon(),
        ],
      ),
    );
  }
}

class _CustomSendIcon extends StatelessWidget {
  const _CustomSendIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppEdgeInsets.a15,
      decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
      child: CustomSvgImage(
        imagePath: SVGImages.sendIcon,
        size: AppSize.size18,
      ),
    );
  }
}
