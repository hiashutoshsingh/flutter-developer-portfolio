import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeading(
              number: '03.',
              title: "Some Things I've Built",
            ),
          ),
          for (final p in PortfolioData.featuredProjects)
            Reveal(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 72),
                child: _FeaturedProject(project: p),
              ),
            ),
        ],
      ),
    );
  }
}

class _FeaturedProject extends StatelessWidget {
  const _FeaturedProject({required this.project});

  final FeaturedProject project;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Featured Project',
          style: TextStyle(color: AppColors.green, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              project.title,
              style: TextStyle(
                fontSize: mobile ? 24 : 28,
                fontWeight: FontWeight.w600,
                color: AppColors.lightestSlate,
              ),
            ),
            if (project.playStoreUrl != null)
              _PlayStoreBadge(url: project.playStoreUrl!),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          constraints: const BoxConstraints(maxWidth: 560),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.lightNavy,
            borderRadius: BorderRadius.circular(6),
            boxShadow: const [
              BoxShadow(
                color: Color(0xb3020c1b),
                blurRadius: 30,
                offset: Offset(0, 10),
                spreadRadius: -15,
              ),
            ],
          ),
          child: Text(
            project.description,
            style: TextStyle(
              color: AppColors.lightSlate,
              fontSize: mobile ? 16 : 17,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 28),
        _ScreenshotCarousel(project: project),
      ],
    );
  }
}

class _PlayStoreBadge extends StatelessWidget {
  const _PlayStoreBadge({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Get it on Google Play',
      child: ExternalLink(
        url: url,
        semanticLabel: 'Get it on Google Play',
        builder: (context, hovered) => AnimatedContainer(
          duration: Motion.fast,
          curve: Motion.curve,
          transform: Matrix4.translationValues(0, hovered ? -3 : 0, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: AppColors.green.withValues(alpha: hovered ? .35 : 0),
                blurRadius: 14,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              'asset/google_play.png',
              width: 130,
              height: 39,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}

/// Horizontally scrolling screenshots with arrow buttons (mouse users can't
/// scroll horizontally with a wheel) and lazily decoded, down-sampled images.
class _ScreenshotCarousel extends StatefulWidget {
  const _ScreenshotCarousel({required this.project});

  final FeaturedProject project;

  @override
  State<_ScreenshotCarousel> createState() => _ScreenshotCarouselState();
}

class _ScreenshotCarouselState extends State<_ScreenshotCarousel> {
  final _controller = ScrollController();
  bool _canBack = false;
  bool _canForward = true;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  void _update() {
    if (!_controller.hasClients) return;
    final p = _controller.position;
    final back = p.pixels > 4;
    final forward = p.pixels < p.maxScrollExtent - 4;
    if (back != _canBack || forward != _canForward) {
      setState(() {
        _canBack = back;
        _canForward = forward;
      });
    }
  }

  void _scrollBy(double dir) {
    final p = _controller.position;
    final target = (p.pixels + dir * p.viewportDimension * 0.8)
        .clamp(0.0, p.maxScrollExtent);
    _controller.animateTo(
      target,
      duration: Motion.slow,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final landscape = widget.project.landscape;
    final height = landscape
        ? (mobile ? 200.0 : 340.0)
        : (mobile ? 380.0 : 460.0);
    final aspect = landscape ? 2880 / 1588 : 1048 / 2025;
    final itemWidth = height * aspect;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final shots = widget.project.screenshots;

    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          NotificationListener<ScrollMetricsNotification>(
            onNotification: (_) {
              _update();
              return false;
            },
            child: ListView.separated(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              itemCount: shots.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, i) => _Screenshot(
                asset: shots[i],
                width: itemWidth,
                height: height,
                cacheHeight: (height * dpr).round(),
                label: '${widget.project.title} screenshot ${i + 1}',
              ),
            ),
          ),
          if (!mobile) ...[
            Positioned(
              left: 8,
              child: _ArrowButton(
                icon: Icons.chevron_left_rounded,
                visible: _canBack,
                onTap: () => _scrollBy(-1),
              ),
            ),
            Positioned(
              right: 8,
              child: _ArrowButton(
                icon: Icons.chevron_right_rounded,
                visible: _canForward,
                onTap: () => _scrollBy(1),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Screenshot extends StatelessWidget {
  const _Screenshot({
    required this.asset,
    required this.width,
    required this.height,
    required this.cacheHeight,
    required this.label,
  });

  final String asset;
  final double width;
  final double height;
  final int cacheHeight;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Hoverable(
      builder: (context, hovered) => AnimatedScale(
        scale: hovered ? 1.02 : 1,
        duration: Motion.medium,
        curve: Motion.curve,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: AppColors.lightNavy,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: hovered ? AppColors.green : AppColors.lightestNavy,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            asset,
            fit: BoxFit.cover,
            cacheHeight: cacheHeight,
            semanticLabel: label,
            frameBuilder: (context, child, frame, sync) => AnimatedOpacity(
              opacity: sync || frame != null ? 1 : 0,
              duration: Motion.medium,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({
    required this.icon,
    required this.visible,
    required this.onTap,
  });

  final IconData icon;
  final bool visible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: Motion.fast,
        child: Hoverable(
          onTap: onTap,
          builder: (context, hovered) => AnimatedContainer(
            duration: Motion.fast,
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.navy.withValues(alpha: .85),
              border: Border.all(
                color: hovered ? AppColors.green : AppColors.lightestNavy,
              ),
            ),
            child: Icon(
              icon,
              color: hovered ? AppColors.green : AppColors.lightestSlate,
            ),
          ),
        ),
      ),
    );
  }
}
