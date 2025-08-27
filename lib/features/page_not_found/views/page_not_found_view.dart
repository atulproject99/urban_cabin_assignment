import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/widgets/buttons/custom_filled_button.dart';
import '../../../common/widgets/custom_sized_boxes.dart';
import '../../../common/widgets/custom_text_widgets.dart';

class PageNotFoundView extends ConsumerWidget {
  const PageNotFoundView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const TextPop24W700('Page not found'),
            const SBH20(),
            CustomFilledButton(text: 'Back to home', onTap: () {}),
          ],
        ),
      ),
    );
  }
}
