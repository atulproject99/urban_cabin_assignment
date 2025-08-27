import 'package:flutter/widgets.dart';

import '../custom_text_widgets.dart';

class CustomUnderlineTextButton extends StatelessWidget {
  const CustomUnderlineTextButton({
    super.key,
    required this.title,
    this.onPressed,
  });
  final String title;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onPressed != null) {
          onPressed!();
        }
      },
      child: UnderlineTextPop14W700(title),
    );
  }
}
