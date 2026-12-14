import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/link.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/links.dart';

/// Builds a child that knows whether the pointer is over it.
class Hoverable extends StatefulWidget {
  const Hoverable({super.key, required this.builder, this.onTap, this.cursor});

  final Widget Function(BuildContext context, bool hovered) builder;
  final VoidCallback? onTap;
  final MouseCursor? cursor;

  @override
  State<Hoverable> createState() => _HoverableState();
}

class _HoverableState extends State<Hoverable> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.cursor ??
          (widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer),
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: widget.builder(context, _hovered),
      ),
    );
  }
}

/// An external link: a real `<a>` on web (middle-click / open in new tab
/// work), with a hover-aware builder.
class ExternalLink extends StatelessWidget {
  const ExternalLink({
    super.key,
    required this.url,
    required this.builder,
    this.semanticLabel,
  });

  final String url;
  final String? semanticLabel;
  final Widget Function(BuildContext context, bool hovered) builder;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.parse(url);
    return Semantics(
      label: semanticLabel,
      link: true,
      child: Link(
        uri: uri,
        target: LinkTarget.blank,
        builder: (context, follow) => Hoverable(
          onTap: uri.scheme == 'mailto' ? () => openUrl(url) : follow,
          builder: builder,
        ),
      ),
    );
  }
}

/// "01. About Me ————"
class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.number, required this.title});

  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '$number ',
            style: TextStyle(
              color: AppColors.green,
              fontSize: mobile ? 18 : 22,
              fontWeight: FontWeight.w400,
            ),
          ),
          Flexible(
            child: Text(
              title,
              style: TextStyle(
                color: AppColors.lightestSlate,
                fontSize: mobile ? 26 : 32,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 20),
          if (!mobile)
            Expanded(
              child: Container(
                height: 1,
                constraints: const BoxConstraints(maxWidth: 300),
                color: AppColors.lightestNavy,
              ),
            ),
        ],
      ),
    );
  }
}

/// Outlined green button, used for CTAs.
class OutlineCta extends StatelessWidget {
  const OutlineCta({
    super.key,
    required this.label,
    required this.url,
  });

  final String label;
  final String url;

  @override
  Widget build(BuildContext context) {
    return ExternalLink(
      url: url,
      builder: (context, hovered) => AnimatedContainer(
        duration: Motion.fast,
        curve: Motion.curve,
        transform: Matrix4.translationValues(
          hovered ? -4 : 0,
          hovered ? -4 : 0,
          0,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
        decoration: BoxDecoration(
          color: hovered ? AppColors.greenTint : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.green),
          boxShadow: [
            if (hovered)
              const BoxShadow(color: AppColors.green, offset: Offset(4, 4)),
          ],
        ),
        child: Text(
          label,
          style: const TextStyle(color: AppColors.green, fontSize: 15),
        ),
      ),
    );
  }
}

class SocialIcon extends StatelessWidget {
  const SocialIcon({super.key, required this.link, this.size = 22});

  final SocialLink link;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: link.name,
      child: ExternalLink(
        url: link.url,
        semanticLabel: link.name,
        builder: (context, hovered) => AnimatedContainer(
          duration: Motion.fast,
          curve: Motion.curve,
          padding: const EdgeInsets.all(10),
          transform: Matrix4.translationValues(0, hovered ? -3 : 0, 0),
          child: SvgPicture.asset(
            link.icon,
            width: size,
            height: size,
            colorFilter: ColorFilter.mode(
              hovered ? AppColors.green : AppColors.lightSlate,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}

/// Bullet row with the green ▹ marker.
class Bullet extends StatelessWidget {
  const Bullet({super.key, required this.text, this.fontSize = 16});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: fontSize * 0.3),
          child: Icon(
            Icons.play_arrow_rounded,
            size: fontSize,
            color: AppColors.green,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: AppColors.slate,
              fontSize: fontSize,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}

/// Centres content and caps its width.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.maxWidth = 1000,
    this.verticalPadding,
  });

  final Widget child;
  final double maxWidth;
  final double? verticalPadding;

  @override
  Widget build(BuildContext context) {
    final pad = context.pagePadding;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth + pad * 2),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: pad,
            vertical: verticalPadding ?? (context.isMobile ? 64 : 100),
          ),
          child: child,
        ),
      ),
    );
  }
}
