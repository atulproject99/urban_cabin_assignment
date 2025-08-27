import 'package:flutter/material.dart';

import '../extensions/context_extension.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget mobileLayout;
  final Widget tabletLayout;
  final Widget desktopLayout;

  const ResponsiveBuilder({
    super.key,
    required this.mobileLayout,
    required this.tabletLayout,
    required this.desktopLayout,
  });

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return mobileLayout;
    } else if (context.isTablet) {
      return tabletLayout;
    } else {
      return desktopLayout;
    }
  }
}
