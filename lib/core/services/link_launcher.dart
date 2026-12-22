import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens external links. Never throws: a failed launch must not crash the page.
abstract final class LinkLauncher {
  static Uri mailto(String email) => Uri(scheme: 'mailto', path: email);

  static Future<void> open(Uri uri) async {
    try {
      final ok = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_blank',
      );
      if (!ok) debugPrint('Could not launch $uri');
    } on Exception catch (e) {
      debugPrint('Could not launch $uri: $e');
    }
  }
}
