import 'package:flutter/material.dart';

import '../../constants/duration_constants.dart';
import '../../keys/app_keys.dart';

class CustomBottomSheet {
  /// Method to show bottom sheet
  static void showBottomSheet({
    required Widget Function(BuildContext) builder,
  }) {
    showModalBottomSheet(
      context: AppKeys.navigatorKey.currentContext!,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      useRootNavigator: true,
      sheetAnimationStyle: const AnimationStyle(
        duration: DurationConstants.ms400,
      ),
      builder: builder,
    );
  }
}
