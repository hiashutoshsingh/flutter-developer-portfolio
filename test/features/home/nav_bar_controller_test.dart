import 'package:flutter_developer_portfolio/features/home/state/nav_bar_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late NavBarController controller;

  setUp(() => controller = NavBarController(barHeight: 76));
  tearDown(() => controller.dispose());

  test('starts visible and unscrolled', () {
    expect(controller.value, const NavBarState());
  });

  test('hides on scroll down and shows on scroll up', () {
    controller.onScroll(400);
    expect(controller.value.hidden, isTrue);
    expect(controller.value.scrolled, isTrue);

    controller.onScroll(300);
    expect(controller.value.hidden, isFalse);
  });

  test('stays visible near the top', () {
    controller.onScroll(50);
    expect(controller.value.hidden, isFalse);
  });

  test('ignores small jitter', () {
    controller
      ..onScroll(400)
      ..onScroll(397);
    expect(controller.value.hidden, isTrue);
  });

  test('notifies only when the state changes', () {
    var calls = 0;
    controller
      ..addListener(() => calls++)
      ..onScroll(400)
      ..onScroll(500)
      ..onScroll(600);
    expect(calls, 1);
  });
}
