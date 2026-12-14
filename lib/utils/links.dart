import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';

/// Opens [url] in a new tab (web) or the external browser (mobile).
/// Never throws: a failed launch must not crash the page.
Future<void> openUrl(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  try {
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
    if (!ok) debugPrint('Could not launch $url');
  } catch (e) {
    debugPrint('Could not launch $url: $e');
  }
}

Uri get mailUri => Uri(scheme: 'mailto', path: PortfolioData.email);

Future<void> openMail() => openUrl(mailUri.toString());
