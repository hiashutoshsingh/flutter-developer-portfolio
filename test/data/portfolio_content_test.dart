import 'dart:io';

import 'package:flutter_developer_portfolio/data/content/portfolio_content.dart';
import 'package:flutter_developer_portfolio/data/models/job.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every referenced asset exists', () {
    final assets = [
      for (final p in PortfolioContent.featuredProjects) ...p.screenshots,
      for (final s in PortfolioContent.socials) s.icon,
      'asset/profile.png',
      'asset/google_play.png',
    ];
    for (final asset in assets) {
      expect(File(asset).existsSync(), isTrue, reason: asset);
    }
  });

  test('every link is an absolute https or http url', () {
    final urls = [
      for (final j in PortfolioContent.jobs) j.url,
      for (final p in PortfolioContent.featuredProjects) ?p.playStoreUrl,
      for (final p in PortfolioContent.otherProjects) ?p.url,
      for (final s in PortfolioContent.socials) s.url,
      PortfolioContent.sourceUrl,
      PortfolioContent.inspirationUrl,
    ];
    for (final url in urls) {
      final uri = Uri.parse(url);
      expect(uri.hasScheme && uri.host.isNotEmpty, isTrue, reason: url);
    }
  });

  test('every job has at least one point', () {
    for (final job in PortfolioContent.jobs) {
      expect(job.points, isNotEmpty, reason: job.company);
    }
  });

  test('job period label includes the location when known', () {
    const job = Job(
      company: 'A',
      title: 'B',
      url: 'https://a.com',
      start: 'Jan 2020',
      end: 'Present',
      points: ['x'],
      location: 'Bengaluru',
    );
    expect(job.periodLabel, 'Jan 2020 — Present  ·  Bengaluru');
  });
}
