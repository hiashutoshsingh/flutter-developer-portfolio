import 'package:flutter/foundation.dart';

@immutable
class NavBarState {
  const NavBarState({this.hidden = false, this.scrolled = false});

  /// Slid out of view (user is scrolling down).
  final bool hidden;

  /// Page is scrolled away from the top (bar gets a shadow).
  final bool scrolled;

  @override
  bool operator ==(Object other) =>
      other is NavBarState &&
      other.hidden == hidden &&
      other.scrolled == scrolled;

  @override
  int get hashCode => Object.hash(hidden, scrolled);
}

/// Turns scroll offsets into nav bar visibility: hide on scroll down,
/// show on scroll up, always show near the top. Listeners are only told
/// when the state really changes, so scrolling does not rebuild the page.
class NavBarController extends ValueNotifier<NavBarState> {
  NavBarController({required this.barHeight, this.threshold = 6})
    : super(const NavBarState());

  final double barHeight;

  /// Smallest scroll step that flips visibility; ignores jitter.
  final double threshold;

  double _lastOffset = 0;

  void onScroll(double offset) {
    final delta = offset - _lastOffset;
    _lastOffset = offset;

    var hidden = value.hidden;
    if (offset < barHeight) {
      hidden = false;
    } else if (delta > threshold) {
      hidden = true;
    } else if (delta < -threshold) {
      hidden = false;
    }
    value = NavBarState(hidden: hidden, scrolled: offset > 20);
  }
}
