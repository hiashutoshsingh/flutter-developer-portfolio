import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../data/models/featured_project.dart';
import '../../../shared/widgets/surface_card.dart';
import 'play_store_badge.dart';
import 'screenshot_carousel.dart';

class FeaturedProjectTile extends StatelessWidget {
  const FeaturedProjectTile({super.key, required this.project});

  final FeaturedProject project;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final playStoreUrl = project.playStoreUrl;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Featured Project', style: AppTextStyles.label),
        const SizedBox(height: 8),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(project.title, style: AppTextStyles.title(mobile: mobile)),
            if (playStoreUrl != null) PlayStoreBadge(url: playStoreUrl),
          ],
        ),
        const SizedBox(height: 16),
        SurfaceCard(
          raised: true,
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            project.description,
            style: TextStyle(
              color: AppColors.lightSlate,
              fontSize: mobile ? 16 : 17,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 28),
        ScreenshotCarousel(project: project),
      ],
    );
  }
}
