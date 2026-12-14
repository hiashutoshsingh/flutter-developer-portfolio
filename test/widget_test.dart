import 'package:material_ui/material_ui.dart';
import 'package:flutter_developer_portfolio/data/portfolio_data.dart';
import 'package:flutter_developer_portfolio/main.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pump(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const PortfolioApp());
  // Particle ticker never settles, so pump a fixed time.
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  for (final entry in {
    'desktop': const Size(1440, 900),
    'tablet': const Size(900, 1100),
    'mobile': const Size(375, 812),
  }.entries) {
    testWidgets('renders without layout errors on ${entry.key}',
        (tester) async {
      await _pump(tester, entry.value);
      expect(find.text('${PortfolioData.name}.'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Scroll the whole page to exercise every section.
      final scrollable = find.byType(Scrollable).first;
      for (var i = 0; i < 30; i++) {
        await tester.drag(scrollable, const Offset(0, -500));
        await tester.pump(const Duration(milliseconds: 300));
      }
      expect(find.text('Get In Touch'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('experience tabs switch content', (tester) async {
    await _pump(tester, const Size(1440, 900));
    final second = PortfolioData.jobs[1];
    final tab = find.text(second.company).first;
    await tester.runAsync(() => Scrollable.ensureVisible(
          tester.element(tab),
          alignment: 0.5,
        ));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(tab);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(second.title), findsOneWidget);
  });
}
