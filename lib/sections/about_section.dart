import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final fontSize = mobile ? 17.0 : 18.0;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final p in PortfolioData.about)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              p,
              style: TextStyle(
                color: AppColors.slate,
                fontSize: fontSize,
                height: 1.6,
              ),
            ),
          ),
        Text(
          "Here are a few technologies I've been working with:",
          style: TextStyle(
            color: AppColors.slate,
            fontSize: fontSize,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, c) {
            final itemWidth = (c.maxWidth / 2).clamp(0.0, 220.0);
            return Wrap(
              runSpacing: 10,
              children: [
                for (final t in PortfolioData.techStack)
                  SizedBox(
                    width: itemWidth,
                    child: Bullet(text: t, fontSize: 15),
                  ),
              ],
            );
          },
        ),
      ],
    );

    return SectionContainer(
      maxWidth: 900,
      child: Reveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(number: '01.', title: 'About Me'),
            if (mobile) ...[
              text,
              const SizedBox(height: 48),
              const Center(child: _ProfilePhoto(size: 260)),
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: text),
                  const SizedBox(width: 56),
                  const Expanded(flex: 2, child: _ProfilePhoto(size: 300)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Photo with the offset green frame that shifts on hover.
class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return Hoverable(
      builder: (context, hovered) => ConstrainedBox(
        constraints: BoxConstraints(maxWidth: size),
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedPositioned(
                duration: Motion.fast,
                curve: Motion.curve,
                left: hovered ? 14 : 20,
                top: hovered ? 14 : 20,
                right: hovered ? -14 : -20,
                bottom: hovered ? -14 : -20,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.green, width: 2),
                  ),
                ),
              ),
              Positioned.fill(
                child: AnimatedContainer(
                  duration: Motion.fast,
                  transform: Matrix4.translationValues(
                    hovered ? -4 : 0,
                    hovered ? -4 : 0,
                    0,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      'asset/profile.png',
                      fit: BoxFit.cover,
                      cacheWidth: (size * dpr).round(),
                      semanticLabel: PortfolioData.name,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
