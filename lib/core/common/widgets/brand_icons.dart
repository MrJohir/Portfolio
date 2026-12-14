import 'package:flutter/material.dart';

/// Monochrome GitHub mark
class GithubIcon extends StatelessWidget {
  const GithubIcon({super.key, this.size = 18, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _GithubPainter(color ?? Colors.black),
    );
  }
}

/// Monochrome WhatsApp mark
class WhatsappIcon extends StatelessWidget {
  const WhatsappIcon({super.key, this.size = 18, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _WhatsappPainter(color ?? Colors.black),
    );
  }
}

class _GithubPainter extends CustomPainter {
  _GithubPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final s = size.width / 16;
    final path = Path()
      ..moveTo(8 * s, 0)
      ..cubicTo(3.58 * s, 0, 0, 3.58 * s, 0, 8 * s)
      ..cubicTo(0, 11.54 * s, 2.29 * s, 14.53 * s, 5.47 * s, 15.59 * s)
      ..cubicTo(5.87 * s, 15.67 * s, 6.02 * s, 15.42 * s, 6.02 * s, 15.21 * s)
      ..cubicTo(6.02 * s, 15.02 * s, 6.01 * s, 14.4 * s, 6.01 * s, 13.72 * s)
      ..cubicTo(3.78 * s, 14.21 * s, 3.31 * s, 12.77 * s, 3.31 * s, 12.77 * s)
      ..cubicTo(2.95 * s, 11.84 * s, 2.42 * s, 11.59 * s, 2.42 * s, 11.59 * s)
      ..cubicTo(1.69 * s, 11.09 * s, 2.48 * s, 11.1 * s, 2.48 * s, 11.1 * s)
      ..cubicTo(3.3 * s, 11.16 * s, 3.73 * s, 11.94 * s, 3.73 * s, 11.94 * s)
      ..cubicTo(4.45 * s, 13.17 * s, 5.61 * s, 12.81 * s, 6.07 * s, 12.61 * s)
      ..cubicTo(6.14 * s, 12.09 * s, 6.35 * s, 11.74 * s, 6.58 * s, 11.54 * s)
      ..cubicTo(4.79 * s, 11.34 * s, 2.9 * s, 10.64 * s, 2.9 * s, 7.58 * s)
      ..cubicTo(2.9 * s, 6.71 * s, 3.21 * s, 5.99 * s, 3.72 * s, 5.43 * s)
      ..cubicTo(3.64 * s, 5.23 * s, 3.36 * s, 4.41 * s, 3.8 * s, 3.31 * s)
      ..cubicTo(3.8 * s, 3.31 * s, 4.47 * s, 3.09 * s, 6.02 * s, 4.15 * s)
      ..cubicTo(6.66 * s, 3.97 * s, 7.34 * s, 3.88 * s, 8.02 * s, 3.88 * s)
      ..cubicTo(8.7 * s, 3.88 * s, 9.38 * s, 3.97 * s, 10.02 * s, 4.15 * s)
      ..cubicTo(11.57 * s, 3.09 * s, 12.24 * s, 3.31 * s, 12.24 * s, 3.31 * s)
      ..cubicTo(12.68 * s, 4.41 * s, 12.4 * s, 5.23 * s, 12.32 * s, 5.43 * s)
      ..cubicTo(12.83 * s, 5.99 * s, 13.14 * s, 6.71 * s, 13.14 * s, 7.58 * s)
      ..cubicTo(13.14 * s, 10.65 * s, 11.24 * s, 11.33 * s, 9.44 * s, 11.53 * s)
      ..cubicTo(9.73 * s, 11.78 * s, 10 * s, 12.28 * s, 10 * s, 13.05 * s)
      ..cubicTo(10 * s, 14.16 * s, 9.99 * s, 15.05 * s, 9.99 * s, 15.21 * s)
      ..cubicTo(9.99 * s, 15.42 * s, 10.14 * s, 15.67 * s, 10.54 * s, 15.59 * s)
      ..cubicTo(13.72 * s, 14.53 * s, 16 * s, 11.54 * s, 16 * s, 8 * s)
      ..cubicTo(16 * s, 3.58 * s, 12.42 * s, 0, 8 * s, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _GithubPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _WhatsappPainter extends CustomPainter {
  _WhatsappPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final s = size.width / 24;

    // Speech-bubble body with even-odd phone cutout
    final path = Path()..fillType = PathFillType.evenOdd;

    // Main circle
    path.addOval(
      Rect.fromCircle(center: Offset(12 * s, 11.5 * s), radius: 9.2 * s),
    );

    // Tail
    path.moveTo(4.2 * s, 21.5 * s);
    path.lineTo(6.8 * s, 17.2 * s);
    path.lineTo(9.2 * s, 18.6 * s);
    path.close();

    // Phone handset cutout
    final phone = Path()
      ..moveTo(8.1 * s, 7.2 * s)
      ..cubicTo(7.5 * s, 7.2 * s, 7 * s, 7.5 * s, 6.7 * s, 8 * s)
      ..cubicTo(6.1 * s, 8.9 * s, 6 * s, 10.1 * s, 6.3 * s, 11.1 * s)
      ..cubicTo(7.2 * s, 14.4 * s, 9.7 * s, 17.2 * s, 13 * s, 18.5 * s)
      ..cubicTo(14 * s, 18.9 * s, 15.1 * s, 18.7 * s, 15.9 * s, 18.1 * s)
      ..cubicTo(16.3 * s, 17.7 * s, 16.5 * s, 17.1 * s, 16.5 * s, 16.5 * s)
      ..lineTo(16.5 * s, 15 * s)
      ..cubicTo(16.5 * s, 14.5 * s, 16.1 * s, 14.1 * s, 15.6 * s, 14 * s)
      ..lineTo(13.8 * s, 13.5 * s)
      ..cubicTo(13.3 * s, 13.4 * s, 12.8 * s, 13.6 * s, 12.5 * s, 14 * s)
      ..lineTo(12 * s, 14.7 * s)
      ..cubicTo(10.7 * s, 14 * s, 9.6 * s, 12.8 * s, 9 * s, 11.4 * s)
      ..lineTo(9.7 * s, 10.9 * s)
      ..cubicTo(10.1 * s, 10.6 * s, 10.3 * s, 10.1 * s, 10.2 * s, 9.6 * s)
      ..lineTo(9.7 * s, 7.9 * s)
      ..cubicTo(9.6 * s, 7.4 * s, 9.1 * s, 7.2 * s, 8.6 * s, 7.2 * s)
      ..close();

    path.addPath(phone, Offset.zero);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WhatsappPainter oldDelegate) =>
      oldDelegate.color != color;
}
