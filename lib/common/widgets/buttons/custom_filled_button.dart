import 'package:flutter/material.dart';

import '../../theme/app_font_size.dart';

class CustomFilledButton extends StatelessWidget {
  const CustomFilledButton({
    super.key,
    this.onTap,
    this.height,
    this.width,
    required this.text,
    this.child,
    this.color,
    this.borderRadius,
  });

  final GestureTapCallback? onTap;
  final double? height;
  final double? width;
  final String text;
  final Widget? child;
  final Color? color;
  final BorderRadius? borderRadius; // New parameter for border radius

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? AppSize.size50,
      width: width,
      child: ElevatedButton(
        onPressed: onTap,
        style: ButtonStyle(
          backgroundColor:
              color != null ? WidgetStateProperty.all<Color>(color!) : null,
          shape:
              borderRadius != null
                  ? WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: borderRadius!, // Default radius
                    ),
                  )
                  : null,
        ),
        child:
            child ?? Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}
