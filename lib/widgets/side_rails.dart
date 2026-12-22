import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import 'common.dart';

/// Fixed social icons on the left of wide screens.
class SideRails extends StatelessWidget {
  const SideRails({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 28,
          bottom: 0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final s in PortfolioData.socials) SocialIcon(link: s),
              const SizedBox(height: 16),
              Container(width: 1, height: 90, color: AppColors.lightSlate),
            ],
          ),
        ),
      ],
    );
  }
}
