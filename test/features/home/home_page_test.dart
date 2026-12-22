import 'package:flutter_developer_portfolio/app/app.dart';
import 'package:flutter_developer_portfolio/data/content/portfolio_content.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _pumpApp(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const PortfolioApp());
  // The particle ticker never settles, so pump a fixed time.
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  const viewports = {
    'desktop': Size(1440, 900),
    'tablet': Size(900, 1100),
    'mobile': Size(375, 812),
  };

  for (final MapEntry(key: name, value: size) in viewports.entries) {
    testWidgets('renders every section without errors on $name', (
      tester,
    ) async {
      await _pumpApp(tester, size);
      expect(find.text('${PortfolioContent.name}.'), findsOneWidget);
      expect(tester.takeException(), isNull);

      final page = find.byType(Scrollable).first;
      for (var i = 0; i < 30; i++) {
        await tester.drag(page, const Offset(0, -500));
        await tester.pump(const Duration(milliseconds: 300));
      }
      expect(find.text('Get In Touch'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('experience tabs switch the job shown', (tester) async {
    await _pumpApp(tester, viewports['desktop']!);
    final job = PortfolioContent.jobs[1];
    final tab = find.text(job.company).first;
    await tester.runAsync(
      () => Scrollable.ensureVisible(tester.element(tab), alignment: 0.5),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(tab);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(job.title), findsOneWidget);
  });

  testWidgets('mobile menu opens with every section', (tester) async {
    await _pumpApp(tester, viewports['mobile']!);
    await tester.tap(find.byTooltip('Menu'));
    await tester.pump(const Duration(seconds: 1));
    for (final label in ['About', 'Experience', 'Work', 'Contact']) {
      expect(find.text(label), findsOneWidget);
    }
  });
}
