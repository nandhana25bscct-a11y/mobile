import 'package:material_ui/material_ui.dart';

class SkillFlowLogo extends StatelessWidget {
  const SkillFlowLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _SkillFlowLogoPainter(),
        child: Center(
          child: Icon(
            Icons.school_rounded,
            size: size * 0.42,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _SkillFlowLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final gradient = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF42A5F5), Color(0xFF1565C0)],
    );

    final background = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.fill;
    final radius = size.width * 0.29;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        rect.deflate(size.width * 0.04),
        Radius.circular(radius),
      ),
      background,
    );

    final flowPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.78)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.045
      ..strokeCap = StrokeCap.round;

    final firstFlow = Path()
      ..moveTo(size.width * 0.18, size.height * 0.64)
      ..cubicTo(
        size.width * 0.34,
        size.height * 0.46,
        size.width * 0.48,
        size.height * 0.78,
        size.width * 0.82,
        size.height * 0.36,
      );
    canvas.drawPath(firstFlow, flowPaint);

    canvas.drawCircle(
      Offset(size.width * 0.82, size.height * 0.36),
      size.width * 0.035,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
