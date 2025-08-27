import 'package:flutter/material.dart';

import '../../utils/dialogs/custom_dialog.dart';
import 'custom_outlined_button.dart';

class CustomCloseButton extends StatelessWidget {
  const CustomCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomOutlinedButton(
      icon: Icons.close,
      onTap: CustomDialog.closeDialog,
    );
  }
}
