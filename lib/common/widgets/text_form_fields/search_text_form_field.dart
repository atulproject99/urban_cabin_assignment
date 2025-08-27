import 'package:flutter/cupertino.dart';

import '../../constants/image_path_constants.dart';

import '../../theme/app_font_size.dart';
import '../../utils/debouncer.dart';
import '../images/custom_svg_image.dart';
import 'custom_text_form_field.dart';

class SearchTextFormField extends StatelessWidget {
  const SearchTextFormField({
    super.key,
    this.onChanged,
    this.hintText,
    this.onFieldSubmitted,
    this.autofocus = false,
    this.suffixIcon,
  });

  final ValueChanged<String>? onChanged;
  final String? hintText;
  final ValueChanged<String>? onFieldSubmitted;
  final bool autofocus;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      onChanged: (value) {
        Debouncer.debounce(() {
          onChanged?.call(value);
        });
      },
      onFieldSubmitted: onFieldSubmitted,
      textInputAction: TextInputAction.search,
      prefixIcon: UnconstrainedBox(
        child: CustomSvgImage(imagePath: '', size: AppSize.size24),
      ),
      hintText: hintText ?? '',
      suffixIcon: suffixIcon,
    );
  }
}
