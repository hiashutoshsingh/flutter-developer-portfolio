import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/social_link.dart';
import 'external_link.dart';
import 'hover_lift.dart';

class SocialIcon extends StatelessWidget {
  const SocialIcon({super.key, required this.link, this.size = 22});

  final SocialLink link;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: link.name,
      child: ExternalLink(
        uri: Uri.parse(link.url),
        semanticLabel: link.name,
        builder: (context, hovered) => HoverLift(
          active: hovered,
          child: Padding(
            padding: const EdgeInsets.all(10),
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
      ),
    );
  }
}

/// All social icons in a wrapping row.
class SocialIconRow extends StatelessWidget {
  const SocialIconRow({super.key, required this.links});

  final List<SocialLink> links;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      children: [for (final link in links) SocialIcon(link: link)],
    );
  }
}
