import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';

import '../theme/app_theme.dart';

/// Lightweight drifting star field painted behind the page.
///
/// Particles are stored in normalised (0..1) coordinates so a window resize
/// never resets the animation, and the painter repaints through a
/// [Listenable] instead of rebuilding widgets every frame.
class ParticleBackground extends StatefulWidget {
  const ParticleBackground({super.key, this.count = 60});

  final int count;

  @override
  State<ParticleBackground> createState() => _ParticleBackgroundState();
}

class _Particle {
  _Particle(Random r)
      : x = r.nextDouble(),
        y = r.nextDouble(),
        dx = (r.nextDouble() - .5) * 0.012,
        dy = (r.nextDouble() - .5) * 0.012,
        radius = 0.6 + r.nextDouble() * 1.4,
        phase = r.nextDouble() * pi * 2,
        color = _colors[r.nextInt(_colors.length)];

  static const _colors = [
    AppColors.green,
    AppColors.white,
    AppColors.lightSlate,
  ];

  double x, y;
  final double dx, dy, radius, phase;
  final Color color;
}

class _ParticleBackgroundState extends State<ParticleBackground>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final _time = ValueNotifier<double>(0);
  late List<_Particle> _particles;
  Duration _last = Duration.zero;

  @override
  void initState() {
    super.initState();
    final r = Random(7);
    _particles = List.generate(widget.count, (_) => _Particle(r));
    _ticker = createTicker(_tick);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion && _ticker.isActive) {
      _ticker.stop();
    } else if (!reduceMotion && !_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    }
  }

  @override
  void didUpdateWidget(ParticleBackground old) {
    super.didUpdateWidget(old);
    if (old.count != widget.count) {
      final r = Random(7);
      _particles = List.generate(widget.count, (_) => _Particle(r));
    }
  }

  void _tick(Duration elapsed) {
    final dt = (elapsed - _last).inMicroseconds / 1e6;
    _last = elapsed;
    if (dt <= 0 || dt > .1) return; // skip first frame & tab-switch jumps
    for (final p in _particles) {
      p.x = (p.x + p.dx * dt) % 1.0;
      p.y = (p.y + p.dy * dt) % 1.0;
    }
    _time.value = elapsed.inMicroseconds / 1e6;
  }

  @override
  void dispose() {
    _ticker.dispose();
    _time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _ParticlePainter(_particles, _time),
        size: Size.infinite,
      ),
    );
  }
}

class _ParticlePainter extends CustomPainter {
  _ParticlePainter(this.particles, this.time) : super(repaint: time);

  final List<_Particle> particles;
  final ValueNotifier<double> time;
  final _paint = Paint();

  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value;
    for (final p in particles) {
      final twinkle = .35 + .45 * (0.5 + 0.5 * sin(t * 1.2 + p.phase));
      _paint.color = p.color.withValues(alpha: twinkle);
      canvas.drawCircle(
        Offset(p.x * size.width, p.y * size.height),
        p.radius,
        _paint,
      );
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => old.particles != particles;
}
