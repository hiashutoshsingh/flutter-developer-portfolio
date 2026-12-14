import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/links.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return SectionContainer(
      maxWidth: 600,
      verticalPadding: mobile ? 80 : 120,
      child: Reveal(
        child: Column(
          children: [
            const Text(
              "04. What's Next?",
              style: TextStyle(color: AppColors.green, fontSize: 16),
            ),
            const SizedBox(height: 16),
            Text(
              'Get In Touch',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: mobile ? 40 : 56,
                fontWeight: FontWeight.w800,
                color: AppColors.lightestSlate,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "My inbox is always open. Whether you have a question, a project "
              "idea or just want to say hi, I'll get back to you!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.slate,
                fontSize: 18,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 48),
            OutlineCta(label: 'Say Hello', url: mailUri.toString()),
          ],
        ),
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final showSocials = !context.isDesktop;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
      child: Column(
        children: [
          if (showSocials)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  for (final s in PortfolioData.socials) SocialIcon(link: s),
                ],
              ),
            ),
          ExternalLink(
            url: PortfolioData.sourceUrl,
            builder: (context, hovered) => _FooterText(
              'Designed & built by ${PortfolioData.name} with Flutter',
              hovered: hovered,
            ),
          ),
          const SizedBox(height: 6),
          ExternalLink(
            url: PortfolioData.inspirationUrl,
            builder: (context, hovered) => _FooterText(
              'Inspired by Brittany Chiang',
              hovered: hovered,
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterText extends StatelessWidget {
  const _FooterText(this.text, {required this.hovered});

  final String text;
  final bool hovered;

  @override
  Widget build(BuildContext context) {
    return AnimatedDefaultTextStyle(
      duration: Motion.fast,
      style: TextStyle(
        fontFamily: kFontFamily,
        fontSize: 13,
        color: hovered ? AppColors.green : AppColors.slate,
      ),
      child: Text(text, textAlign: TextAlign.center),
    );
  }
}
