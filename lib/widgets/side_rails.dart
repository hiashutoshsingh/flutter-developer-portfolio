import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/links.dart';
import 'common.dart';

/// Fixed social icons (left) and email (right) on wide screens.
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
              const _Line(),
            ],
          ),
        ),
        Positioned(
          right: 28,
          bottom: 0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RotatedBox(
                quarterTurns: 1,
                child: ExternalLink(
                  url: mailUri.toString(),
                  semanticLabel: 'Email ${PortfolioData.email}',
                  builder: (context, hovered) => AnimatedPadding(
                    duration: Motion.fast,
                    curve: Motion.curve,
                    padding: EdgeInsets.only(
                      left: hovered ? 0 : 6,
                      right: hovered ? 6 : 0,
                    ),
                    child: AnimatedDefaultTextStyle(
                      duration: Motion.fast,
                      style: TextStyle(
                        fontFamily: kFontFamily,
                        fontSize: 13,
                        letterSpacing: 1.5,
                        color:
                            hovered ? AppColors.green : AppColors.lightSlate,
                      ),
                      child: const Text(PortfolioData.email),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const _Line(),
            ],
          ),
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 90, color: AppColors.lightSlate);
  }
}
