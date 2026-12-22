import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_tokens.dart';

/// Moves [child] by [offset] while [active], with the shared hover motion.
class HoverLift extends StatelessWidget {
  const HoverLift({
    super.key,
    required this.active,
    required this.child,
    this.offset = const Offset(0, -3),
    this.duration = Motion.fast,
  });

  final bool active;
  final Offset offset;
  final Duration duration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween(end: active ? offset : Offset.zero),
      duration: duration,
      curve: Motion.curve,
      child: child,
      builder: (context, value, child) =>
          Transform.translate(offset: value, child: child),
    );
  }
}
