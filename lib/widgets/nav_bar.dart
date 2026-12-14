import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import 'common.dart';

class NavItem {
  const NavItem(this.number, this.label);

  final String number;
  final String label;
}

const navItems = [
  NavItem('01.', 'About'),
  NavItem('02.', 'Experience'),
  NavItem('03.', 'Work'),
  NavItem('04.', 'Contact'),
];

/// Frosted top bar. Hides when scrolling down, comes back when scrolling up.
class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.hidden,
    required this.scrolled,
    required this.onLogoTap,
    required this.onNavTap,
    required this.onMenuTap,
  });

  static const height = 76.0;

  final bool hidden;
  final bool scrolled;
  final VoidCallback onLogoTap;
  final ValueChanged<int> onNavTap;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return AnimatedSlide(
      offset: hidden ? const Offset(0, -1) : Offset.zero,
      duration: Motion.medium,
      curve: Motion.curve,
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AnimatedContainer(
            duration: Motion.medium,
            height: scrolled ? height - 6 : height,
            padding: EdgeInsets.symmetric(horizontal: mobile ? 20 : 40),
            decoration: BoxDecoration(
              color: AppColors.navy.withValues(alpha: .85),
              boxShadow: [
                if (scrolled)
                  const BoxShadow(
                    color: Color(0xb3020c1b),
                    blurRadius: 30,
                    offset: Offset(0, 10),
                    spreadRadius: -10,
                  ),
              ],
            ),
            child: Row(
              children: [
                _Logo(onTap: onLogoTap),
                const Spacer(),
                if (mobile)
                  IconButton(
                    tooltip: 'Menu',
                    onPressed: onMenuTap,
                    icon: const Icon(
                      Icons.menu_rounded,
                      color: AppColors.green,
                      size: 30,
                    ),
                  )
                else
                  for (var i = 0; i < navItems.length; i++)
                    _NavLink(item: navItems[i], onTap: () => onNavTap(i)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Back to top',
      child: Hoverable(
        onTap: onTap,
        builder: (context, hovered) => AnimatedContainer(
          duration: Motion.fast,
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: hovered ? AppColors.greenTint : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.green, width: 2),
          ),
          child: Text(
            PortfolioData.shortName[0],
            style: const TextStyle(
              color: AppColors.green,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.item, required this.onTap});

  final NavItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Hoverable(
        onTap: onTap,
        builder: (context, hovered) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${item.number} ',
                  style: const TextStyle(color: AppColors.green),
                ),
                TextSpan(
                  text: item.label,
                  style: TextStyle(
                    color: hovered
                        ? AppColors.green
                        : AppColors.lightestSlate,
                  ),
                ),
              ],
            ),
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ),
    );
  }
}

/// Slide-in menu for phones.
class MobileMenu extends StatelessWidget {
  const MobileMenu({super.key, required this.onNavTap});

  final ValueChanged<int> onNavTap;

  @override
  Widget build(BuildContext context) {
    final width = (context.screenWidth * 0.75).clamp(0.0, 400.0);
    return Drawer(
      width: width,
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
            for (var i = 0; i < navItems.length; i++)
              Hoverable(
                onTap: () => onNavTap(i),
                builder: (context, hovered) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Column(
                    children: [
                      Text(
                        navItems[i].number,
                        style: const TextStyle(
                          color: AppColors.green,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        navItems[i].label,
                        style: TextStyle(
                          fontSize: 20,
                          color: hovered
                              ? AppColors.green
                              : AppColors.lightestSlate,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  for (final s in PortfolioData.socials) SocialIcon(link: s),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
