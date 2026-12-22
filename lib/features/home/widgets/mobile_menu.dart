import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/hoverable.dart';
import '../../../shared/widgets/social_icon.dart';
import '../state/home_section.dart';

/// Slide-in menu for phones.
class MobileMenu extends StatelessWidget {
  const MobileMenu({super.key, required this.onSectionTap});

  final ValueChanged<HomeSection> onSectionTap;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: (context.screenWidth * 0.75).clamp(0.0, 400.0),
      backgroundColor: AppColors.lightNavy,
      shape: const RoundedRectangleBorder(),
      child: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: IconButton(
                  tooltip: 'Close menu',
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.green,
                    size: 30,
                  ),
                ),
              ),
            ),
            const Spacer(),
            for (final section in HomeSection.values)
              _MenuItem(section: section, onTap: () => onSectionTap(section)),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: SocialIconRow(links: PortfolioContent.socials),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({required this.section, required this.onTap});

  final HomeSection section;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Hoverable(
        onTap: onTap,
        builder: (context, hovered) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Column(
            children: [
              Text(
                section.number,
                style: const TextStyle(color: AppColors.green, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                section.navLabel,
                style: TextStyle(
                  fontSize: 20,
                  color: hovered ? AppColors.green : AppColors.lightestSlate,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
