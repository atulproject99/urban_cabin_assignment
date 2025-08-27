import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_font_size.dart';
import '../utils/dialogs/custom_dialog.dart';
import 'buttons/custom_back_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.backgroundColor,
    this.textColor,
    this.leadingIconColor,
  });

  final Color? backgroundColor;
  final Color? textColor;
  final Color? leadingIconColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: UnconstrainedBox(
        child: CustomBackButton(
          onTap: CustomDialog.closeScreen,
          color: leadingIconColor ?? AppColors.black,
        ),
      ),
      title: Text(
        title,
        style: textColor == null ? null : TextStyle(color: textColor),
      ),
      backgroundColor: backgroundColor,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppSize.size54);
}
