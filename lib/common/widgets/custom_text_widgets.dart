import 'package:flutter/material.dart';

import '../extensions/context_extension.dart';
import '../extensions/size_extension.dart';

class TextPop24W700 extends StatelessWidget {
  const TextPop24W700(this.text, {super.key, this.textAlign, this.color});

  final String text;
  final TextAlign? textAlign;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: context.textTheme.headlineMedium!.copyWith(color: color),
    );
  }
}

class TextPop32W400 extends StatelessWidget {
  const TextPop32W400(this.text, {super.key, this.textAlign, this.color});

  final String text;
  final TextAlign? textAlign;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: context.textTheme.headlineSmall!.copyWith(
        color: color,
        fontSize: 32.sp,
      ),
    );
  }
}

class TextPop24W400 extends StatelessWidget {
  const TextPop24W400(this.text, {super.key, this.textAlign, this.color});

  final String text;
  final TextAlign? textAlign;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: context.textTheme.headlineSmall!.copyWith(color: color),
    );
  }
}

class TextPop22W400 extends StatelessWidget {
  const TextPop22W400(
    this.text, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.color,
  });

  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.titleLarge!.copyWith(color: color),
    );
  }
}

class TextPop18W500 extends StatelessWidget {
  const TextPop18W500(
    this.text, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.color,
  });

  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.headlineLarge!.copyWith(color: color),
    );
  }
}

class TextPop16W500 extends StatelessWidget {
  const TextPop16W500(
    this.text, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.color,
  });

  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.titleMedium!.copyWith(color: color),
    );
  }
}

class TextPop16W700 extends StatelessWidget {
  const TextPop16W700(
    this.text, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.color,
  });

  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.headlineMedium!.copyWith(color: color),
    );
  }
}

class TextPop16W400 extends StatelessWidget {
  const TextPop16W400(
    this.text, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.color,
  });

  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.bodyLarge!.copyWith(color: color),
    );
  }
}

class TextPop14W700 extends StatelessWidget {
  const TextPop14W700(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: context.textTheme.labelLarge!.copyWith(color: color),
    );
  }
}

class UnderlineTextPop14W700 extends StatelessWidget {
  const UnderlineTextPop14W700(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.labelLarge!.copyWith(
        color: color,
        decoration: TextDecoration.underline,
        decorationColor: color,
      ),
    );
  }
}

class TextPop14W500 extends StatelessWidget {
  const TextPop14W500(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.titleSmall!.copyWith(color: color),
    );
  }
}

class TextPop14W400 extends StatelessWidget {
  const TextPop14W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      style: context.textTheme.bodyMedium!.copyWith(color: color),
    );
  }
}

class UnderlineTextPop14W400 extends StatelessWidget {
  const UnderlineTextPop14W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.bodyMedium!.copyWith(
        color: color,
        decoration: TextDecoration.underline,
        decorationColor: color,
      ),
    );
  }
}

class TextPop12W500 extends StatelessWidget {
  const TextPop12W500(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      style: context.textTheme.labelMedium!.copyWith(color: color),
    );
  }
}

class TextPop12W700 extends StatelessWidget {
  const TextPop12W700(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      style: context.textTheme.labelLarge!.copyWith(color: color, fontSize: 12),
    );
  }
}

class TextPop12W400 extends StatelessWidget {
  const TextPop12W400(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: context.textTheme.bodySmall!.copyWith(color: color),
    );
  }
}

class TextPop11W500 extends StatelessWidget {
  const TextPop11W500(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.labelSmall!.copyWith(color: color),
    );
  }
}

class UnderlineTextPop11W500 extends StatelessWidget {
  const UnderlineTextPop11W500(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: context.textTheme.labelSmall!.copyWith(
        color: color,
        decoration: TextDecoration.underline,
        decorationColor: color,
      ),
    );
  }
}
