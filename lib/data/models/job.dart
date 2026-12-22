class Job {
  const Job({
    required this.company,
    required this.title,
    required this.url,
    required this.start,
    required this.end,
    required this.points,
    this.location,
  });

  final String company;
  final String title;
  final String url;
  final String start;
  final String end;
  final List<String> points;
  final String? location;

  /// "Feb 2026 — Present  ·  Bengaluru"
  String get periodLabel => ['$start — $end', ?location].join('  ·  ');
}
