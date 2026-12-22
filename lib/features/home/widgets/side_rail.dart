import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/social_icon.dart';

/// Social icons fixed to the bottom-left of wide screens.
class SideRail extends StatelessWidget {
  const SideRail({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final link in PortfolioContent.socials) SocialIcon(link: link),
            const SizedBox(height: 16),
            Container(width: 1, height: 90, color: AppColors.lightSlate),
          ],
        ),
      ),
    );
  }
}
