class OtherProject {
  const OtherProject({
    required this.title,
    required this.description,
    this.url,
    this.tech = const [],
  });

  final String title;
  final String description;

  /// Optional: cards without a link are shown but not clickable.
  final String? url;
  final List<String> tech;
}
