import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../data/content/portfolio_content.dart';
import '../../../shared/widgets/hoverable.dart';
import '../state/home_section.dart';
import '../state/nav_bar_controller.dart';

/// Frosted top bar. Rebuilds only when [controller] changes.
class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.controller,
    required this.onLogoTap,
    required this.onSectionTap,
    required this.onMenuTap,
  });

  static const height = 76.0;

  final NavBarController controller;
  final VoidCallback onLogoTap;
  final ValueChanged<HomeSection> onSectionTap;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    // Built once; only the animated shell below listens to the controller.
    final content = Row(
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
          for (final section in HomeSection.values)
            _NavLink(section: section, onTap: () => onSectionTap(section)),
      ],
    );

    return ValueListenableBuilder<NavBarState>(
      valueListenable: controller,
      child: content,
      builder: (context, state, child) => AnimatedSlide(
        offset: state.hidden ? const Offset(0, -1) : Offset.zero,
        duration: Motion.medium,
        curve: Motion.curve,
        child: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: AnimatedContainer(
              duration: Motion.medium,
              height: state.scrolled ? height - 6 : height,
              padding: EdgeInsets.symmetric(horizontal: mobile ? 20 : 40),
              decoration: BoxDecoration(
                color: AppColors.navy.withValues(alpha: .85),
                boxShadow: state.scrolled ? AppShadows.cardRaised : null,
              ),
              child: child,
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
            PortfolioContent.shortName[0],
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
  const _NavLink({required this.section, required this.onTap});

  final HomeSection section;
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
                  text: '${section.number} ',
                  style: const TextStyle(color: AppColors.green),
                ),
                TextSpan(
                  text: section.navLabel,
                  style: TextStyle(
                    color: hovered ? AppColors.green : AppColors.lightestSlate,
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
