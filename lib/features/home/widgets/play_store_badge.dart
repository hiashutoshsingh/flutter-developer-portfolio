import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/external_link.dart';
import '../../../shared/widgets/hover_lift.dart';

class PlayStoreBadge extends StatelessWidget {
  const PlayStoreBadge({super.key, required this.url});

  static const _label = 'Get it on Google Play';

  final String url;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: _label,
      child: ExternalLink(
        uri: Uri.parse(url),
        semanticLabel: _label,
        builder: (context, hovered) => HoverLift(
          active: hovered,
          child: AnimatedContainer(
            duration: Motion.fast,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.medium),
              boxShadow: [
                BoxShadow(
                  color: AppColors.green.withValues(alpha: hovered ? .35 : 0),
                  blurRadius: 14,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.medium),
              child: Image.asset(
                'asset/google_play.png',
                width: 130,
                height: 39,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
