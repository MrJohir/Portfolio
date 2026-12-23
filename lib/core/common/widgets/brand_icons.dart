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

/// Monochrome LinkedIn mark
class LinkedinIcon extends StatelessWidget {
  const LinkedinIcon({super.key, this.size = 18, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _BrandIconPainter(
        color: color ?? Colors.black,
        pathData: _linkedinPath,
        viewBox: 24,
      ),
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
      painter: _BrandIconPainter(
        color: color ?? Colors.black,
        pathData: _whatsappPath,
        viewBox: 24,
      ),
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

class _BrandIconPainter extends CustomPainter {
  _BrandIconPainter({
    required this.color,
    required this.pathData,
    required this.viewBox,
  });

  final Color color;
  final String pathData;
  final double viewBox;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final path = _pathFromSvg(pathData, size.width / viewBox);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BrandIconPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.pathData != pathData ||
      oldDelegate.viewBox != viewBox;
}

const _linkedinPath =
    'M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 5.455v6.286zM5.337 7.433c-1.144 0-2.063-.926-2.063-2.065 0-1.138.92-2.063 2.063-2.063 1.14 0 2.064.925 2.064 2.063 0 1.139-.925 2.065-2.064 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z';

const _whatsappPath =
    'M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.007-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z';

Path _pathFromSvg(String data, double scale) {
  final reader = _SvgPathReader(data);
  final path = Path()..fillType = PathFillType.evenOdd;

  var command = '';
  var x = 0.0;
  var y = 0.0;
  var startX = 0.0;
  var startY = 0.0;
  var lastCx = 0.0;
  var lastCy = 0.0;
  var lastWasCubic = false;

  double nextNum() => reader.readNumber() * scale;
  double nextRaw() => reader.readNumber();

  while (reader.hasMore) {
    if (reader.nextIsCommand) {
      command = reader.readCommand();
    } else if (command == 'M') {
      command = 'L';
    } else if (command == 'm') {
      command = 'l';
    }

    switch (command) {
      case 'M':
        x = nextNum();
        y = nextNum();
        path.moveTo(x, y);
        startX = x;
        startY = y;
        lastWasCubic = false;
        break;
      case 'm':
        x += nextNum();
        y += nextNum();
        path.moveTo(x, y);
        startX = x;
        startY = y;
        lastWasCubic = false;
        break;
      case 'L':
        x = nextNum();
        y = nextNum();
        path.lineTo(x, y);
        lastWasCubic = false;
        break;
      case 'l':
        x += nextNum();
        y += nextNum();
        path.lineTo(x, y);
        lastWasCubic = false;
        break;
      case 'H':
        x = nextNum();
        path.lineTo(x, y);
        lastWasCubic = false;
        break;
      case 'h':
        x += nextNum();
        path.lineTo(x, y);
        lastWasCubic = false;
        break;
      case 'V':
        y = nextNum();
        path.lineTo(x, y);
        lastWasCubic = false;
        break;
      case 'v':
        y += nextNum();
        path.lineTo(x, y);
        lastWasCubic = false;
        break;
      case 'C':
        final x1 = nextNum();
        final y1 = nextNum();
        final x2 = nextNum();
        final y2 = nextNum();
        x = nextNum();
        y = nextNum();
        path.cubicTo(x1, y1, x2, y2, x, y);
        lastCx = x2;
        lastCy = y2;
        lastWasCubic = true;
        break;
      case 'c':
        final x1 = x + nextNum();
        final y1 = y + nextNum();
        final x2 = x + nextNum();
        final y2 = y + nextNum();
        x += nextNum();
        y += nextNum();
        path.cubicTo(x1, y1, x2, y2, x, y);
        lastCx = x2;
        lastCy = y2;
        lastWasCubic = true;
        break;
      case 'S':
        final x1 = lastWasCubic ? (2 * x - lastCx) : x;
        final y1 = lastWasCubic ? (2 * y - lastCy) : y;
        final x2 = nextNum();
        final y2 = nextNum();
        x = nextNum();
        y = nextNum();
        path.cubicTo(x1, y1, x2, y2, x, y);
        lastCx = x2;
        lastCy = y2;
        lastWasCubic = true;
        break;
      case 's':
        final x1 = lastWasCubic ? (2 * x - lastCx) : x;
        final y1 = lastWasCubic ? (2 * y - lastCy) : y;
        final x2 = x + nextNum();
        final y2 = y + nextNum();
        x += nextNum();
        y += nextNum();
        path.cubicTo(x1, y1, x2, y2, x, y);
        lastCx = x2;
        lastCy = y2;
        lastWasCubic = true;
        break;
      case 'A':
      case 'a':
        final rx = nextNum().abs();
        final ry = nextNum().abs();
        final rotation = nextRaw();
        final largeArc = reader.readFlag();
        final sweep = reader.readFlag();
        if (command == 'A') {
          x = nextNum();
          y = nextNum();
        } else {
          x += nextNum();
          y += nextNum();
        }
        path.arcToPoint(
          Offset(x, y),
          radius: Radius.elliptical(rx, ry),
          rotation: rotation,
          largeArc: largeArc,
          clockwise: sweep,
        );
        lastWasCubic = false;
        break;
      case 'Z':
      case 'z':
        path.close();
        x = startX;
        y = startY;
        lastWasCubic = false;
        break;
      default:
        reader.skipUnknown();
        lastWasCubic = false;
    }
  }

  return path;
}

class _SvgPathReader {
  _SvgPathReader(this.data);

  final String data;
  int _index = 0;

  bool get hasMore {
    _skipSeparators();
    return _index < data.length;
  }

  bool get nextIsCommand {
    _skipSeparators();
    if (_index >= data.length) return false;
    final code = data.codeUnitAt(_index);
    return (code >= 65 && code <= 90) || (code >= 97 && code <= 122);
  }

  String readCommand() {
    _skipSeparators();
    return data[_index++];
  }

  double readNumber() {
    _skipSeparators();
    final start = _index;
    if (_index < data.length &&
        (data[_index] == '+' || data[_index] == '-')) {
      _index++;
    }
    _readDigits();
    if (_index < data.length && data[_index] == '.') {
      _index++;
      _readDigits();
    }
    if (_index < data.length &&
        (data[_index] == 'e' || data[_index] == 'E')) {
      _index++;
      if (_index < data.length &&
          (data[_index] == '+' || data[_index] == '-')) {
        _index++;
      }
      _readDigits();
    }
    return double.parse(data.substring(start, _index));
  }

  bool readFlag() {
    _skipSeparators();
    return data[_index++] == '1';
  }

  void skipUnknown() {
    if (_index < data.length) _index++;
  }

  void _skipSeparators() {
    while (_index < data.length) {
      final char = data[_index];
      if (char == ' ' ||
          char == ',' ||
          char == '\n' ||
          char == '\t' ||
          char == '\r') {
        _index++;
      } else {
        break;
      }
    }
  }

  void _readDigits() {
    while (_index < data.length) {
      final code = data.codeUnitAt(_index);
      if (code >= 48 && code <= 57) {
        _index++;
      } else {
        break;
      }
    }
  }
}
