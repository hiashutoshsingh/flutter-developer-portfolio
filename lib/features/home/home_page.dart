import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/particle_background.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/hero_section.dart';
import 'sections/other_projects_section.dart';
import 'sections/projects_section.dart';
import 'state/home_section.dart';
import 'state/nav_bar_controller.dart';
import 'widgets/footer.dart';
import 'widgets/mobile_menu.dart';
import 'widgets/nav_bar.dart';
import 'widgets/side_rail.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scroll = ScrollController();
  final _navBar = NavBarController(barHeight: NavBar.height);
  final _sectionKeys = {
    for (final section in HomeSection.values) section: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() => _navBar.onScroll(_scroll.offset));
  }

  @override
  void dispose() {
    _scroll.dispose();
    _navBar.dispose();
    super.dispose();
  }

  Future<void> _scrollTo(HomeSection section) async {
    final target = _sectionKeys[section]!.currentContext;
    if (target == null) return;
    await Scrollable.ensureVisible(
      target,
      duration: Motion.scroll,
      curve: Motion.scrollCurve,
    );
  }

  void _scrollToTop() =>
      _scroll.animateTo(0, duration: Motion.scroll, curve: Motion.scrollCurve);

  void _onMenuSectionTap(HomeSection section) {
    Navigator.of(context).pop();
    // Let the drawer start closing before scrolling.
    Future.delayed(const Duration(milliseconds: 250), () {
      if (mounted) _scrollTo(section);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.navy,
      endDrawerEnableOpenDragGesture: false,
      endDrawer: mobile ? MobileMenu(onSectionTap: _onMenuSectionTap) : null,
      body: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: ParticleBackground(count: mobile ? 35 : 70),
            ),
          ),
          Positioned.fill(
            child: Scrollbar(
              controller: _scroll,
              child: SingleChildScrollView(
                controller: _scroll,
                child: SafeArea(
                  top: false,
                  child: Column(
                    children: [
                      const HeroSection(),
                      AboutSection(key: _sectionKeys[HomeSection.about]),
                      ExperienceSection(
                        key: _sectionKeys[HomeSection.experience],
                      ),
                      ProjectsSection(key: _sectionKeys[HomeSection.work]),
                      const OtherProjectsSection(),
                      ContactSection(key: _sectionKeys[HomeSection.contact]),
                      const Footer(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (context.isDesktop) const Positioned.fill(child: SideRail()),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: NavBar(
                controller: _navBar,
                onLogoTap: _scrollToTop,
                onSectionTap: _scrollTo,
                onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
