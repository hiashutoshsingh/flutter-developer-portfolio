import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/links.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final width = context.screenWidth;
    // Fluid type: scales between phone and desktop.
    final big = (width * 0.07).clamp(40.0, 76.0);
    final height = MediaQuery.sizeOf(context).height;

    const delayStep = Duration(milliseconds: 120);
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: height),
      child: SectionContainer(
        verticalPadding: mobile ? 120 : 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Reveal(
              child: Text(
                'Hi, my name is',
                style: TextStyle(
                  color: AppColors.green,
                  fontSize: mobile ? 16 : 18,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Reveal(
              delay: delayStep,
              child: Text(
                '${PortfolioData.name}.',
                style: Theme.of(context)
                    .textTheme
                    .displayLarge
                    ?.copyWith(fontSize: big),
              ),
            ),
            const SizedBox(height: 12),
            Reveal(
              delay: delayStep * 2,
              child: Text(
                PortfolioData.tagline,
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    ?.copyWith(fontSize: big),
              ),
            ),
            const SizedBox(height: 20),
            Reveal(
              delay: delayStep * 3,
              child: Text(
                PortfolioData.role,
                style: TextStyle(
                  color: AppColors.lightSlate,
                  fontSize: mobile ? 16 : 19,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Reveal(
              delay: delayStep * 3,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 540),
                child: Text(
                  PortfolioData.intro,
                  style: TextStyle(
                    color: AppColors.slate,
                    fontSize: mobile ? 17 : 19,
                    height: 1.6,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 48),
            Reveal(
              delay: delayStep * 4,
              child: OutlineCta(
                label: 'Get In Touch',
                url: mailUri.toString(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
