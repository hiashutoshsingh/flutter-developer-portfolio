import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/link.dart';

import '../../core/services/link_launcher.dart';
import 'hoverable.dart';

/// An external link: a real `<a>` on web, so middle-click and
/// "open in new tab" work, with a hover-aware builder.
class ExternalLink extends StatelessWidget {
  const ExternalLink({
    super.key,
    required this.uri,
    required this.builder,
    this.semanticLabel,
  });

  final Uri uri;
  final String? semanticLabel;
  final HoverWidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      link: true,
      child: Link(
        uri: uri,
        target: LinkTarget.blank,
        builder: (context, follow) => Hoverable(
          // mailto must go through the launcher; a new tab would stay blank.
          onTap: uri.scheme == 'mailto' ? () => LinkLauncher.open(uri) : follow,
          builder: builder,
        ),
      ),
    );
  }
}
