import 'package:flutter/material.dart';

import 'company_flow_models.dart';

/// أيقونات الخدمات الحقيقية مرسومة داخل الكود (بدون صور من الشبكة):
/// تقويم جوجل، Firebase، Telegram، Gemini، Gmail، وساعة الانتظار.
class CompanyFlowServiceIcon extends StatelessWidget {
  final String type;
  final double size;

  const CompanyFlowServiceIcon({
    super.key,
    required this.type,
    this.size = 42,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _ServiceIconPainter(type)),
    );
  }
}

class _ServiceIconPainter extends CustomPainter {
  final String type;

  const _ServiceIconPainter(this.type);

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    switch (type) {
      case CompanyFlowNodeType.triggerOverdue:
      case CompanyFlowNodeType.triggerUpcoming:
        _calendar(canvas, w, h);
        break;
      case CompanyFlowNodeType.weeklySummary:
        _chart(canvas, w, h);
        break;
      case CompanyFlowNodeType.customerCard:
        _firebase(canvas, w, h);
        break;
      case CompanyFlowNodeType.telegram:
        _telegram(canvas, w, h);
        break;
      case CompanyFlowNodeType.geminiReply:
        _gemini(canvas, w, h);
        break;
      case CompanyFlowNodeType.ownerApproval:
        _approval(canvas, w, h);
        break;
      case CompanyFlowNodeType.gmailNotify:
        _gmail(canvas, w, h);
        break;
      default:
        _clock(canvas, w, h);
    }
  }

  Paint _fill(Color color) => Paint()
    ..color = color
    ..style = PaintingStyle.fill;

  void _calendar(Canvas canvas, double w, double h) {
    final RRect body = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.1, h * 0.14, w * 0.8, h * 0.76),
      Radius.circular(w * 0.1),
    );
    canvas.drawRRect(body, _fill(Colors.white));
    canvas.drawRRect(
      body,
      Paint()
        ..color = const Color(0xFFDADCE0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    canvas.save();
    canvas.clipRRect(body);
    canvas.drawRect(
      Rect.fromLTWH(w * 0.1, h * 0.14, w * 0.8, h * 0.24),
      _fill(const Color(0xFF4285F4)),
    );
    canvas.restore();
    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: '31',
        style: TextStyle(
          color: const Color(0xFF4285F4),
          fontSize: w * 0.34,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset((w - tp.width) / 2, h * 0.46));
  }

  void _firebase(Canvas canvas, double w, double h) {
    Path path(List<Offset> points) {
      final Path p = Path()..moveTo(points.first.dx, points.first.dy);
      for (final Offset point in points.skip(1)) {
        p.lineTo(point.dx, point.dy);
      }
      return p..close();
    }

    canvas.drawPath(
      path(<Offset>[
        Offset(w * 0.5, h * 0.04),
        Offset(w * 0.82, h * 0.66),
        Offset(w * 0.5, h * 0.54),
      ]),
      _fill(const Color(0xFFFFCA28)),
    );
    canvas.drawPath(
      path(<Offset>[
        Offset(w * 0.5, h * 0.04),
        Offset(w * 0.18, h * 0.84),
        Offset(w * 0.5, h * 0.97),
        Offset(w * 0.82, h * 0.66),
      ]),
      _fill(const Color(0xFFFFA000)),
    );
    canvas.drawPath(
      path(<Offset>[
        Offset(w * 0.18, h * 0.84),
        Offset(w * 0.5, h * 0.54),
        Offset(w * 0.82, h * 0.66),
        Offset(w * 0.5, h * 0.97),
      ]),
      _fill(const Color(0xFFF57C00)),
    );
  }

  void _telegram(Canvas canvas, double w, double h) {
    canvas.drawCircle(
      Offset(w / 2, h / 2),
      w * 0.47,
      _fill(const Color(0xFF229ED9)),
    );
    final Path plane = Path()
      ..moveTo(w * 0.76, h * 0.27)
      ..lineTo(w * 0.24, h * 0.47)
      ..lineTo(w * 0.4, h * 0.53)
      ..lineTo(w * 0.46, h * 0.72)
      ..lineTo(w * 0.57, h * 0.59)
      ..lineTo(w * 0.71, h * 0.7)
      ..close();
    canvas.drawPath(plane, _fill(Colors.white));
  }

  void _gemini(Canvas canvas, double w, double h) {
    final Path sparkle = Path()
      ..moveTo(w * 0.5, h * 0.05)
      ..quadraticBezierTo(w * 0.57, h * 0.38, w * 0.95, h * 0.5)
      ..quadraticBezierTo(w * 0.57, h * 0.62, w * 0.5, h * 0.95)
      ..quadraticBezierTo(w * 0.43, h * 0.62, w * 0.05, h * 0.5)
      ..quadraticBezierTo(w * 0.43, h * 0.38, w * 0.5, h * 0.05)
      ..close();
    canvas.drawPath(sparkle, _fill(const Color(0xFF4796E3)));
  }

  void _gmail(Canvas canvas, double w, double h) {
    final double top = h * 0.18;
    final double bottom = h * 0.86;
    // جسم الظرف
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.06, bottom)
        ..lineTo(w * 0.06, top + h * 0.12)
        ..lineTo(w * 0.5, h * 0.58)
        ..lineTo(w * 0.94, top + h * 0.12)
        ..lineTo(w * 0.94, bottom)
        ..lineTo(w * 0.74, bottom)
        ..lineTo(w * 0.74, h * 0.44)
        ..lineTo(w * 0.5, h * 0.62)
        ..lineTo(w * 0.26, h * 0.44)
        ..lineTo(w * 0.26, bottom)
        ..close(),
      _fill(const Color(0xFFEA4335)),
    );
    canvas.drawRect(
      Rect.fromLTWH(w * 0.06, top + h * 0.12, w * 0.2, bottom - top - h * 0.12),
      _fill(const Color(0xFF4285F4)),
    );
    canvas.drawRect(
      Rect.fromLTWH(w * 0.74, top + h * 0.12, w * 0.2, bottom - top - h * 0.12),
      _fill(const Color(0xFF34A853)),
    );
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.26, top)
        ..lineTo(w * 0.5, h * 0.36)
        ..lineTo(w * 0.74, top)
        ..lineTo(w * 0.94, top + h * 0.12)
        ..lineTo(w * 0.5, h * 0.58)
        ..lineTo(w * 0.06, top + h * 0.12)
        ..close(),
      _fill(const Color(0xFFFBBC04)),
    );
  }


  void _approval(Canvas canvas, double w, double h) {
    canvas.drawCircle(
      Offset(w / 2, h / 2),
      w * 0.46,
      _fill(const Color(0xFF1C4A38)),
    );
    final Paint check = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.11
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.28, h * 0.52)
        ..lineTo(w * 0.44, h * 0.68)
        ..lineTo(w * 0.74, h * 0.34),
      check,
    );
  }

  void _chart(Canvas canvas, double w, double h) {
    final RRect body = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.08, h * 0.1, w * 0.84, h * 0.8),
      Radius.circular(w * 0.1),
    );
    canvas.drawRRect(body, _fill(Colors.white));
    canvas.drawRRect(
      body,
      Paint()
        ..color = const Color(0xFFDADCE0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    const List<Color> colors = <Color>[
      Color(0xFF4285F4),
      Color(0xFFEA4335),
      Color(0xFFFBBC04),
      Color(0xFF34A853),
    ];
    const List<double> heights = <double>[0.28, 0.45, 0.36, 0.58];
    for (int i = 0; i < 4; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            w * (0.2 + i * 0.17),
            h * (0.8 - heights[i]),
            w * 0.11,
            h * heights[i],
          ),
          Radius.circular(w * 0.03),
        ),
        _fill(colors[i]),
      );
    }
  }

  void _clock(Canvas canvas, double w, double h) {
    canvas.drawCircle(Offset(w / 2, h / 2), w * 0.42, _fill(Colors.white));
    canvas.drawCircle(
      Offset(w / 2, h / 2),
      w * 0.42,
      Paint()
        ..color = const Color(0xFF1C1816)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.07,
    );
    final Paint hands = Paint()
      ..color = const Color(0xFF1C1816)
      ..strokeWidth = w * 0.07
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w / 2, h * 0.28), Offset(w / 2, h / 2), hands);
    canvas.drawLine(Offset(w / 2, h / 2), Offset(w * 0.68, h * 0.6), hands);
  }

  @override
  bool shouldRepaint(covariant _ServiceIconPainter oldDelegate) =>
      oldDelegate.type != type;
}
