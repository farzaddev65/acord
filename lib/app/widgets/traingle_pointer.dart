import 'package:flutter/material.dart';

class TrianglePointer extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const TrianglePointer({
    Key? key,
    this.width = 20,
    this.height = 10,
    this.color = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _TrianglePainter(color),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  _TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, size.height) // پایین سمت چپ
      ..lineTo(size.width / 2, 0) // بالا وسط
      ..lineTo(size.width, size.height) // پایین سمت راست
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
