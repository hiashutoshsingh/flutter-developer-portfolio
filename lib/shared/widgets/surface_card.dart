import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';

/// Light-navy rounded panel with the shared card shadow.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.raised = false,
    this.constraints,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool raised;
  final BoxConstraints? constraints;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Motion.medium,
      curve: Motion.curve,
      constraints: constraints,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.lightNavy,
        borderRadius: BorderRadius.circular(AppRadius.medium),
        boxShadow: raised ? AppShadows.cardRaised : AppShadows.card,
      ),
      child: child,
    );
  }
}
