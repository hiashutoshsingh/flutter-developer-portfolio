import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import 'external_link.dart';
import 'hover_lift.dart';

/// Outlined green call-to-action button.
class OutlineCta extends StatelessWidget {
  const OutlineCta({super.key, required this.label, required this.uri});

  final String label;
  final Uri uri;

  @override
  Widget build(BuildContext context) {
    return ExternalLink(
      uri: uri,
      builder: (context, hovered) => HoverLift(
        active: hovered,
        offset: const Offset(-4, -4),
        child: AnimatedContainer(
          duration: Motion.fast,
          curve: Motion.curve,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
          decoration: BoxDecoration(
            color: hovered ? AppColors.greenTint : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.small),
            border: Border.all(color: AppColors.green),
            boxShadow: [
              if (hovered)
                const BoxShadow(color: AppColors.green, offset: Offset(4, 4)),
            ],
          ),
          child: Text(
            label,
            style: const TextStyle(color: AppColors.green, fontSize: 15),
          ),
        ),
      ),
    );
  }
}
