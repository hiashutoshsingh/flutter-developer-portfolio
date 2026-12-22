import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../data/models/other_project.dart';
import '../../../shared/widgets/external_link.dart';
import '../../../shared/widgets/hover_lift.dart';
import '../../../shared/widgets/hoverable.dart';
import '../../../shared/widgets/surface_card.dart';

/// Card for a smaller project. Clickable only when it has a link.
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final OtherProject project;

  @override
  Widget build(BuildContext context) {
    final url = project.url;
    if (url == null) return Hoverable(builder: _buildCard);
    return ExternalLink(
      uri: Uri.parse(url),
      semanticLabel: '${project.title} on GitHub',
      builder: _buildCard,
    );
  }

  Widget _buildCard(BuildContext context, bool hovered) {
    final linked = project.url != null;
    return HoverLift(
      active: hovered,
      offset: const Offset(0, -7),
      duration: Motion.medium,
      child: SurfaceCard(
        raised: hovered,
        padding: const EdgeInsets.all(28),
        constraints: const BoxConstraints(minHeight: 220),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.folder_open_rounded,
                  color: AppColors.green,
                  size: 36,
                ),
                const Spacer(),
                if (linked)
                  Icon(
                    Icons.open_in_new_rounded,
                    size: 20,
                    color: hovered ? AppColors.green : AppColors.lightSlate,
                  ),
              ],
            ),
            const SizedBox(height: 28),
            AnimatedDefaultTextStyle(
              duration: Motion.fast,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: hovered && linked
                    ? AppColors.green
                    : AppColors.lightestSlate,
              ),
              child: Text(project.title),
            ),
            const SizedBox(height: 10),
            Text(
              project.description,
              style: const TextStyle(
                color: AppColors.lightSlate,
                fontSize: 16,
                height: 1.5,
              ),
            ),
            if (project.tech.isNotEmpty) ...[
              const SizedBox(height: 20),
              Wrap(
                spacing: 14,
                children: [
                  for (final tech in project.tech)
                    Text(
                      tech,
                      style: const TextStyle(
                        color: AppColors.slate,
                        fontSize: 13,
                        letterSpacing: 0.5,
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
