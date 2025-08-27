import 'dart:developer';

import 'package:assignment/common/constants/duration_constants.dart';
import 'package:assignment/common/enums/bottom_menu_enums.dart';
import 'package:assignment/common/theme/app_colors.dart';
import 'package:assignment/common/theme/app_font_size.dart';
import 'package:assignment/common/theme/app_geometry.dart';
import 'package:assignment/common/widgets/custom_sized_boxes.dart';
import 'package:assignment/common/widgets/custom_text_widgets.dart';
import 'package:assignment/common/widgets/images/custom_svg_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigation extends StatefulWidget {
  const CustomBottomNavigation({super.key, required this.onMenuSelected});
  final ValueChanged<BottomMenuEnums> onMenuSelected;

  @override
  State<CustomBottomNavigation> createState() => _CustomBottomNavigationState();
}

class _CustomBottomNavigationState extends State<CustomBottomNavigation> {
  final selectedMenu = ValueNotifier<BottomMenuEnums>(BottomMenuEnums.home);
  @override
  void dispose() {
    selectedMenu.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final path = GoRouter.of(context).state.uri.path;
    log("Path $path");
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: AppBorderRadius.a50,
      ),
      padding: AppEdgeInsets.v15h10,
      margin: AppEdgeInsets.h20,
      child: Row(
        spacing: AppSize.size5,
        children: [
          ...BottomMenuEnums.values.map(
            (e) => Flexible(
              flex: path.contains(e.path) ? 3 : 1,
              child: _MenuItem(
                menuEnum: e,
                isSelected: path.contains(e.path),
                onTap: () {
                  selectedMenu.value = e;
                  widget.onMenuSelected(e);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.menuEnum,
    this.isSelected = false,
    required this.onTap,
  });
  final BottomMenuEnums menuEnum;
  final bool isSelected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: isSelected
          ? Container(
              padding: AppEdgeInsets.v15h10,
              decoration: BoxDecoration(
                color: AppColors.orange,
                borderRadius: AppBorderRadius.a50,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSize.size10,
                children: [
                  CustomSvgImage(
                    imagePath: menuEnum.iconPath,
                    color: AppColors.black,
                    size: AppSize.size18,
                  ),

                  TextPop14W700(menuEnum.title, color: AppColors.black),
                ],
              ),
            ).animate().fade(duration: DurationConstants.ms400)
          : Container(
              padding: AppEdgeInsets.a15,
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                shape: BoxShape.circle,
              ),
              child: CustomSvgImage(
                imagePath: menuEnum.iconPath,
                color: AppColors.white,
                size: AppSize.size18,
              ),
            ),
    );
  }
}
