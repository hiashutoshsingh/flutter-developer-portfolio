import 'package:material_ui/material_ui.dart';

import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/hero_section.dart';
import 'sections/other_projects_section.dart';
import 'sections/projects_section.dart';
import 'theme/app_theme.dart';
import 'widgets/nav_bar.dart';
import 'widgets/particle_background.dart';
import 'widgets/side_rails.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scroll = ScrollController();

  /// One key per nav target: About, Experience, Work, Contact.
  final _sectionKeys = List.generate(navItems.length, (_) => GlobalKey());

  bool _navHidden = false;
  bool _scrolled = false;
  double _lastOffset = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {
    final offset = _scroll.offset;
    final delta = offset - _lastOffset;
    _lastOffset = offset;

    final scrolled = offset > 20;
    var hidden = _navHidden;
    if (offset < NavBar.height) {
      hidden = false;
    } else if (delta > 6) {
      hidden = true;
    } else if (delta < -6) {
      hidden = false;
    }
    if (scrolled != _scrolled || hidden != _navHidden) {
      setState(() {
        _scrolled = scrolled;
        _navHidden = hidden;
      });
    }
  }

  Future<void> _scrollTo(int index) async {
    final ctx = _sectionKeys[index].currentContext;
    if (ctx == null) return;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToTop() => _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeInOutCubic,
      );

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.navy,
      endDrawerEnableOpenDragGesture: false,
      endDrawer: mobile
          ? MobileMenu(
              onNavTap: (i) {
                Navigator.of(context).pop();
                // Let the drawer start closing before scrolling.
                Future.delayed(const Duration(milliseconds: 250), () {
                  if (mounted) _scrollTo(i);
                });
              },
            )
          : null,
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
                      AboutSection(key: _sectionKeys[0]),
                      ExperienceSection(key: _sectionKeys[1]),
                      ProjectsSection(key: _sectionKeys[2]),
                      const OtherProjectsSection(),
                      ContactSection(key: _sectionKeys[3]),
                      const Footer(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (context.isDesktop) const Positioned.fill(child: SideRails()),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: NavBar(
                hidden: _navHidden,
                scrolled: _scrolled,
                onLogoTap: _scrollToTop,
                onNavTap: _scrollTo,
                onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
