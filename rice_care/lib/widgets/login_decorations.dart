import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Composites its child onto the backdrop using [BlendMode.multiply],
/// allowing JPEGs with a solid white background to blend seamlessly over
/// light-colored backgrounds without white rectangular edges.
class MultiplyBlend extends SingleChildRenderObjectWidget {
  const MultiplyBlend({super.key, super.child});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderMultiplyBlend();
}

class _RenderMultiplyBlend extends RenderProxyBox {
  @override
  void paint(PaintingContext context, Offset offset) {
    final layerPaint = Paint()..blendMode = BlendMode.multiply;
    context.canvas.saveLayer(offset & size, layerPaint);
    super.paint(context, offset);
    context.canvas.restore();
  }
}

/// Crisp vector-rendered 4-color Google "G" mark.
class GoogleLogoMark extends StatelessWidget {
  final double size;

  const GoogleLogoMark({super.key, this.size = 26});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: const _GoogleLogoPainter(),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  const _GoogleLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w / 2, h / 2);
    final radius = w * 0.41;
    final strokeWidth = w * 0.19;

    final arcRect = Rect.fromCircle(center: center, radius: radius);

    Paint strokePaint(Color color) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt
      ..isAntiAlias = true;

    // Angles in radians (0 = 3 o'clock, clockwise positive).
    const deg = 3.141592653589793 / 180.0;

    // Red top arc
    canvas.drawArc(
      arcRect,
      -138 * deg,
      98 * deg,
      false,
      strokePaint(const Color(0xFFEA4335)),
    );

    // Yellow left arc
    canvas.drawArc(
      arcRect,
      142 * deg,
      82 * deg,
      false,
      strokePaint(const Color(0xFFFBBC05)),
    );

    // Green bottom arc
    canvas.drawArc(
      arcRect,
      44 * deg,
      100 * deg,
      false,
      strokePaint(const Color(0xFF34A853)),
    );

    // Blue right arc
    canvas.drawArc(
      arcRect,
      -8 * deg,
      54 * deg,
      false,
      strokePaint(const Color(0xFF4285F4)),
    );

    // Blue horizontal crossbar clipped to the outer circle edge.
    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: w * 0.505)),
    );
    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final barHeight = strokeWidth * 0.96;
    canvas.drawRect(
      Rect.fromLTWH(w * 0.49, center.dy - barHeight / 2, w * 0.52, barHeight),
      barPaint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Decorative double-leaf green swoosh displayed beneath the RiceCare wordmark.
class RiceCareLeafSwoosh extends StatelessWidget {
  final double width;
  final double height;

  const RiceCareLeafSwoosh({super.key, this.width = 210, this.height = 24});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: const _RiceCareLeafSwooshPainter(),
    );
  }
}

class _RiceCareLeafSwooshPainter extends CustomPainter {
  const _RiceCareLeafSwooshPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Left bright-green leaf blade.
    final leftLeaf = Path()
      ..moveTo(0, h * 0.16)
      ..quadraticBezierTo(w * 0.23, h * -0.05, w * 0.42, h * 0.58)
      ..quadraticBezierTo(w * 0.21, h * 0.78, w * 0.08, h * 0.25)
      ..close();

    final leftPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF66B92B), Color(0xFF2D8C22)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, w * 0.45, h));
    canvas.drawPath(leftLeaf, leftPaint);

    // Subtle white vein along left leaf.
    final veinPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    final leftVein = Path()
      ..moveTo(w * 0.11, h * 0.26)
      ..quadraticBezierTo(w * 0.25, h * 0.34, w * 0.37, h * 0.54);
    canvas.drawPath(leftVein, veinPaint);

    // Sweeping dark-to-medium green right ribbon curve.
    final ribbon = Path()
      ..moveTo(w * 0.17, h * 0.70)
      ..quadraticBezierTo(w * 0.36, h * 1.15, w * 0.60, h * 0.45)
      ..quadraticBezierTo(w * 0.78, h * -0.02, w, h * 0.36)
      ..quadraticBezierTo(w * 0.78, h * 0.22, w * 0.62, h * 0.62)
      ..quadraticBezierTo(w * 0.38, h * 1.26, w * 0.17, h * 0.70)
      ..close();

    final ribbonPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF145E1E), Color(0xFF2A8E28), Color(0xFF56B028)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(w * 0.15, 0, w * 0.85, h));
    canvas.drawPath(ribbon, ribbonPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Tapered curved green accent stroke displayed under the tagline.
class TaglineAccentStroke extends StatelessWidget {
  final double width;
  final double height;

  const TaglineAccentStroke({super.key, this.width = 165, this.height = 10});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: const _TaglineAccentPainter(),
    );
  }
}

class _TaglineAccentPainter extends CustomPainter {
  const _TaglineAccentPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(0, h * 0.92)
      ..quadraticBezierTo(w * 0.42, h * -0.1, w, h * 0.18)
      ..quadraticBezierTo(w * 0.45, h * 0.35, 0, h * 0.92)
      ..close();

    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF1D7A2A), Color(0xFF0E5E1D)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Layered lime and emerald wave transition between the rice field photo
/// and the green Google Sign-In section, plus the bottom dark-green waves.
class LoginBottomWavesPainter extends CustomPainter {
  const LoginBottomWavesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Upper back lime-green highlight wave.
    final upperLimePath = Path()
      ..moveTo(0, h * 0.08)
      ..cubicTo(w * 0.22, h * -0.02, w * 0.42, h * 0.14, w * 0.62, h * 0.10)
      ..cubicTo(w * 0.80, h * 0.06, w * 0.92, h * 0.02, w, h * 0.00)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final upperLimePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFACF042), Color(0xFF8CD625), Color(0xFF66BC21)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(0, 0, w, h * 0.25));
    canvas.drawPath(upperLimePath, upperLimePaint);

    // 2. Main green gradient body wave covering the Google button zone.
    final mainWavePath = Path()
      ..moveTo(0, h * 0.16)
      ..cubicTo(w * 0.22, h * 0.05, w * 0.44, h * 0.17, w * 0.68, h * 0.14)
      ..cubicTo(w * 0.84, h * 0.12, w * 0.94, h * 0.05, w, h * 0.00)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final mainWavePaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF0A7D1E),
          Color(0xFF0B781E),
          Color(0xFF289F2F),
          Color(0xFF7CD34C),
          Color(0xFFC5F0A8),
        ],
        stops: [0.0, 0.34, 0.56, 0.72, 0.84],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(mainWavePath, mainWavePaint);

    // 3. Lower lime-green wave accent above the university footer.
    final lowerLimePath = Path()
      ..moveTo(0, h * 0.74)
      ..cubicTo(w * 0.22, h * 0.66, w * 0.42, h * 0.78, w * 0.66, h * 0.76)
      ..cubicTo(w * 0.82, h * 0.74, w * 0.92, h * 0.67, w, h * 0.70)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final lowerLimePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF8BD824), Color(0xFF72C61B), Color(0xFF9AE030)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(0, h * 0.66, w, h * 0.20));
    canvas.drawPath(lowerLimePath, lowerLimePaint);

    // 4. Deep forest green footer wave band.
    final footerWavePath = Path()
      ..moveTo(0, h * 0.81)
      ..cubicTo(w * 0.24, h * 0.71, w * 0.46, h * 0.82, w * 0.68, h * 0.80)
      ..cubicTo(w * 0.84, h * 0.79, w * 0.93, h * 0.73, w, h * 0.75)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final footerWavePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF06691A), Color(0xFF034E13)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, h * 0.72, w, h * 0.28));
    canvas.drawPath(footerWavePath, footerWavePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
