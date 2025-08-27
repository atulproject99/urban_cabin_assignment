import 'package:flutter/material.dart';

import 'custom_outlined_button.dart';

class CustomForwardButton extends StatelessWidget {
  const CustomForwardButton({super.key, this.onTap});

  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedButton(
      onTap: onTap,
      icon: Icons.arrow_forward_ios_rounded,
    );
  }
}
