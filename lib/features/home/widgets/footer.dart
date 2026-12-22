import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/external_link.dart';
import '../../../shared/widgets/social_icon.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
      child: Column(
        children: [
          // Wide screens already show these in the side rail.
          if (!context.isDesktop)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: SocialIconRow(links: PortfolioContent.socials),
            ),
          const _FooterLink(
            text: 'Designed & built by ${PortfolioContent.name} with Flutter',
            url: PortfolioContent.sourceUrl,
          ),
          const SizedBox(height: 6),
          const _FooterLink(
            text: 'Inspired by Brittany Chiang',
            url: PortfolioContent.inspirationUrl,
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.text, required this.url});

  final String text;
  final String url;

  @override
  Widget build(BuildContext context) {
    return ExternalLink(
      uri: Uri.parse(url),
      builder: (context, hovered) => AnimatedDefaultTextStyle(
        duration: Motion.fast,
        style: TextStyle(
          fontFamily: kFontFamily,
          fontSize: 13,
          color: hovered ? AppColors.green : AppColors.slate,
        ),
        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}
