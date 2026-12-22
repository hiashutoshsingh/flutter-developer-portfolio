import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';

/// Centres a page section and caps its content width.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.maxWidth = 1000,
    this.verticalPadding,
  });

  final Widget child;

  /// Max width of the content, without the page padding.
  final double maxWidth;
  final double? verticalPadding;

  @override
  Widget build(BuildContext context) {
    final pad = context.pagePadding;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth + pad * 2),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: pad,
            vertical: verticalPadding ?? (context.isMobile ? 64 : 100),
          ),
          child: child,
        ),
      ),
    );
  }
}
