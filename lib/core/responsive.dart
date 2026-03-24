import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext c) => MediaQuery.of(c).size.width < 600;
  static bool isTablet(BuildContext c) =>
      MediaQuery.of(c).size.width >= 600 && MediaQuery.of(c).size.width < 1200;
  static bool isDesktop(BuildContext c) => MediaQuery.of(c).size.width >= 1200;
  static double width(BuildContext c) => MediaQuery.of(c).size.width;
  static double height(BuildContext c) => MediaQuery.of(c).size.height;
  static double hPadding(BuildContext c) => isDesktop(c)
      ? width(c) * 0.2
      : isTablet(c)
      ? width(c) * 0.1
      : 16.0;
}

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 600,
  });
  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
