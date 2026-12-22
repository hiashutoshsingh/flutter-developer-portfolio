import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/bullet.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/section_container.dart';
import '../../../shared/widgets/section_heading.dart';
import '../state/home_section.dart';
import '../widgets/profile_photo.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static const _section = HomeSection.about;
  static const _photo = 'asset/profile.png';

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final bodyStyle = AppTextStyles.body(mobile: mobile);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final paragraph in PortfolioContent.about)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(paragraph, style: bodyStyle),
          ),
        Text(
          "Here are a few technologies I've been working with:",
          style: bodyStyle,
        ),
        const SizedBox(height: 20),
        const _TechGrid(items: PortfolioContent.techStack),
      ],
    );

    return SectionContainer(
      maxWidth: 900,
      child: Reveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(number: _section.number, title: _section.heading),
            if (mobile) ...[
              text,
              const SizedBox(height: 48),
              const Center(
                child: ProfilePhoto(
                  asset: _photo,
                  size: 260,
                  semanticLabel: PortfolioContent.name,
                ),
              ),
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: text),
                  const SizedBox(width: 56),
                  const Expanded(
                    flex: 2,
                    child: ProfilePhoto(
                      asset: _photo,
                      size: 300,
                      semanticLabel: PortfolioContent.name,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Two-column list of technologies.
class _TechGrid extends StatelessWidget {
  const _TechGrid({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth / 2).clamp(0.0, 220.0);
        return Wrap(
          runSpacing: 10,
          children: [
            for (final item in items)
              SizedBox(
                width: itemWidth,
                child: Bullet(text: item, fontSize: 15),
              ),
          ],
        );
      },
    );
  }
}
