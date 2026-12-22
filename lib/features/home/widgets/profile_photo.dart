import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/hover_lift.dart';
import '../../../shared/widgets/hoverable.dart';

/// Photo with an offset green frame that moves closer on hover.
class ProfilePhoto extends StatelessWidget {
  const ProfilePhoto({
    super.key,
    required this.asset,
    required this.size,
    this.semanticLabel,
  });

  final String asset;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final cacheWidth = (size * MediaQuery.devicePixelRatioOf(context)).round();
    return Hoverable(
      builder: (context, hovered) {
        final frame = hovered ? 14.0 : 20.0;
        return ConstrainedBox(
          constraints: BoxConstraints(maxWidth: size),
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedPositioned(
                  duration: Motion.fast,
                  curve: Motion.curve,
                  left: frame,
                  top: frame,
                  right: -frame,
                  bottom: -frame,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.medium),
                      border: Border.all(color: AppColors.green, width: 2),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: HoverLift(
                    active: hovered,
                    offset: const Offset(-4, -4),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.medium),
                      child: Image.asset(
                        asset,
                        fit: BoxFit.cover,
                        cacheWidth: cacheWidth,
                        semanticLabel: semanticLabel,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
