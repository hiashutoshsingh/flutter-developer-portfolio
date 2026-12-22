import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/services/link_launcher.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/outline_cta.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/section_container.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  static const _stagger = Duration(milliseconds: 120);

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final textTheme = Theme.of(context).textTheme;
    // Fluid type between phone and desktop.
    final bigSize = (context.screenWidth * 0.07).clamp(40.0, 76.0);

    final lines = <Widget>[
      Text(
        'Hi, my name is',
        style: TextStyle(color: AppColors.green, fontSize: mobile ? 16 : 18),
      ),
      Text(
        '${PortfolioContent.name}.',
        style: textTheme.displayLarge?.copyWith(fontSize: bigSize),
      ),
      Text(
        PortfolioContent.tagline,
        style: textTheme.displayMedium?.copyWith(fontSize: bigSize),
      ),
      Text(
        PortfolioContent.role,
        style: TextStyle(
          color: AppColors.lightSlate,
          fontSize: mobile ? 16 : 19,
          fontWeight: FontWeight.w600,
        ),
      ),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540),
        child: Text(
          PortfolioContent.intro,
          style: TextStyle(
            color: AppColors.slate,
            fontSize: mobile ? 17 : 19,
            height: 1.6,
          ),
        ),
      ),
      OutlineCta(
        label: 'Get In Touch',
        uri: LinkLauncher.mailto(PortfolioContent.email),
      ),
    ];
    const gaps = [24.0, 12.0, 20.0, 20.0, 48.0];

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: context.screenHeight),
      child: SectionContainer(
        verticalPadding: mobile ? 120 : 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < lines.length; i++) ...[
              if (i > 0) SizedBox(height: gaps[i - 1]),
              Reveal(delay: _stagger * i, child: lines[i]),
            ],
          ],
        ),
      ),
    );
  }
}
