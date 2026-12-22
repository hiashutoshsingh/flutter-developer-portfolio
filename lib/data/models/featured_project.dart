class FeaturedProject {
  const FeaturedProject({
    required this.title,
    required this.description,
    required this.screenshots,
    this.playStoreUrl,
    this.landscape = false,
  });

  final String title;
  final String description;

  /// Asset paths.
  final List<String> screenshots;
  final String? playStoreUrl;

  /// Screenshots are wide (dashboard) instead of phone-shaped.
  final bool landscape;

  /// Width / height of one screenshot.
  double get screenshotAspectRatio => landscape ? 2880 / 1588 : 1048 / 2025;
}
