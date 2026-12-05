import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Reveals [child] through a circle centred on [center] that grows with
/// [progress] (0..1) until it covers the whole box.
class RadialExpansion extends StatelessWidget {
  const RadialExpansion({
    super.key,
    required this.progress,
    required this.center,
    required this.child,
  });

  final double progress;
  final Offset center;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: _CircleClipper(progress, center), child: child);
  }
}

class _CircleClipper extends CustomClipper<Path> {
  const _CircleClipper(this.progress, this.center);

  final double progress;
  final Offset center;

  @override
  Path getClip(Size size) {
    final radius = [
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      size.bottomRight(Offset.zero),
    ].map((corner) => (corner - center).distance).reduce(math.max);

    return Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius * progress));
  }

  @override
  bool shouldReclip(_CircleClipper old) =>
      old.progress != progress || old.center != center;
}
