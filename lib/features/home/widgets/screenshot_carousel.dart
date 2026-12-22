import 'package:material_ui/material_ui.dart';

import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../data/models/featured_project.dart';
import '../../../shared/widgets/hoverable.dart';

/// Horizontally scrolling screenshots. Arrow buttons help mouse users (a
/// wheel can't scroll sideways); images are decoded lazily and down-sampled.
class ScreenshotCarousel extends StatefulWidget {
  const ScreenshotCarousel({super.key, required this.project});

  final FeaturedProject project;

  @override
  State<ScreenshotCarousel> createState() => _ScreenshotCarouselState();
}

class _ScreenshotCarouselState extends State<ScreenshotCarousel> {
  static const _gap = 16.0;
  static const _edge = 4.0;

  final _controller = ScrollController();
  bool _canBack = false;
  bool _canForward = true;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateArrows);
  }

  void _updateArrows() {
    if (!_controller.hasClients) return;
    final p = _controller.position;
    final back = p.pixels > _edge;
    final forward = p.pixels < p.maxScrollExtent - _edge;
    if (back != _canBack || forward != _canForward) {
      setState(() {
        _canBack = back;
        _canForward = forward;
      });
    }
  }

  void _page(int direction) {
    final p = _controller.position;
    final target = (p.pixels + direction * p.viewportDimension * 0.8).clamp(
      0.0,
      p.maxScrollExtent,
    );
    _controller.animateTo(
      target,
      duration: Motion.slow,
      curve: Motion.scrollCurve,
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
    final project = widget.project;
    final height = switch ((project.landscape, mobile)) {
      (true, true) => 200.0,
      (true, false) => 340.0,
      (false, true) => 380.0,
      (false, false) => 460.0,
    };
    final width = height * project.screenshotAspectRatio;
    final cacheHeight = (height * MediaQuery.devicePixelRatioOf(context))
        .round();
    final shots = project.screenshots;

    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Viewport size changes don't scroll, so refresh arrows on them too.
          NotificationListener<ScrollMetricsNotification>(
            onNotification: (_) {
              _updateArrows();
              return false;
            },
            child: ListView.separated(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              itemCount: shots.length,
              separatorBuilder: (_, _) => const SizedBox(width: _gap),
              itemBuilder: (context, i) => _Screenshot(
                asset: shots[i],
                size: Size(width, height),
                cacheHeight: cacheHeight,
                label: '${project.title} screenshot ${i + 1}',
              ),
            ),
          ),
          if (!mobile) ...[
            Positioned(
              left: 8,
              child: _ArrowButton(
                icon: Icons.chevron_left_rounded,
                tooltip: 'Previous screenshots',
                visible: _canBack,
                onTap: () => _page(-1),
              ),
            ),
            Positioned(
              right: 8,
              child: _ArrowButton(
                icon: Icons.chevron_right_rounded,
                tooltip: 'Next screenshots',
                visible: _canForward,
                onTap: () => _page(1),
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
    required this.size,
    required this.cacheHeight,
    required this.label,
  });

  final String asset;
  final Size size;
  final int cacheHeight;
  final String label;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      asset,
      fit: BoxFit.cover,
      cacheHeight: cacheHeight,
      semanticLabel: label,
      frameBuilder: (context, child, frame, sync) => AnimatedOpacity(
        opacity: sync || frame != null ? 1 : 0,
        duration: Motion.medium,
        child: child,
      ),
    );
    return Hoverable(
      builder: (context, hovered) => AnimatedScale(
        scale: hovered ? 1.02 : 1,
        duration: Motion.medium,
        curve: Motion.curve,
        child: AnimatedContainer(
          duration: Motion.fast,
          width: size.width,
          height: size.height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.lightNavy,
            borderRadius: BorderRadius.circular(AppRadius.large),
            border: Border.all(
              color: hovered ? AppColors.green : AppColors.lightestNavy,
            ),
          ),
          child: image,
        ),
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({
    required this.icon,
    required this.tooltip,
    required this.visible,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final bool visible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: Motion.fast,
        child: Tooltip(
          message: tooltip,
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
      ),
    );
  }
}
