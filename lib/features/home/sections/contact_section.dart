import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/services/link_launcher.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/outline_cta.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/section_container.dart';
import '../state/home_section.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  static const _section = HomeSection.contact;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return SectionContainer(
      maxWidth: 600,
      verticalPadding: mobile ? 80 : 120,
      child: Reveal(
        child: Column(
          children: [
            Text(
              '${_section.number} ${_section.heading}',
              style: const TextStyle(color: AppColors.green, fontSize: 16),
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
              'My inbox is always open. Whether you have a question, a '
              "project idea or just want to say hi, I'll get back to you!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.slate,
                fontSize: 18,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 48),
            OutlineCta(
              label: 'Say Hello',
              uri: LinkLauncher.mailto(PortfolioContent.email),
            ),
          ],
        ),
      ),
    );
  }
}
