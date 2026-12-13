import 'package:flutter/material.dart';

import '../theme/ezy_colors.dart';

class EzyLogo extends StatelessWidget {
  const EzyLogo({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: EzyColors.navy,
        borderRadius: BorderRadius.circular(size * .27),
      ),
      padding: EdgeInsets.all(size * .2),
      child: CustomPaint(painter: _MoleculePainter()),
    );
  }
}

class _MoleculePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final points = <Offset>[
      Offset(size.width * .50, size.height * .16),
      Offset(size.width * .80, size.height * .38),
      Offset(size.width * .68, size.height * .76),
      Offset(size.width * .32, size.height * .76),
      Offset(size.width * .20, size.height * .38),
    ];
    final bond = Paint()
      ..color = EzyColors.neonGreen.withValues(alpha: .68)
      ..strokeWidth = size.shortestSide * .055
      ..strokeCap = StrokeCap.round;
    final node = Paint()..color = EzyColors.neonGreen;

    for (var i = 0; i < points.length; i++) {
      canvas.drawLine(points[i], points[(i + 1) % points.length], bond);
    }
    final radius = size.shortestSide * .105;
    for (final point in points) {
      canvas.drawCircle(point, radius, node);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
