import 'package:flutter/material.dart';
import '../../../core/app_export.dart';

class MoodFaceWidget extends StatelessWidget {
  final String mood;
  final Color faceColor;

  const MoodFaceWidget({
    Key? key,
    required this.mood,
    required this.faceColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120.h,
      height: 120.h,
      decoration: BoxDecoration(
        color: faceColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10.h,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: CustomPaint(
        painter: MoodFacePainter(mood: mood),
        size: Size(120.h, 120.h),
      ),
    );
  }
}

class MoodFacePainter extends CustomPainter {
  final String mood;

  MoodFacePainter({required this.mood});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.h;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    canvas.drawCircle(center, radius - 10.h, paint);

    switch (mood.toLowerCase()) {
      case 'calm':
        _drawCalmFace(canvas, center, paint);
        break;
      case 'happy':
        _drawHappyFace(canvas, center, paint);
        break;
      case 'excited':
        _drawExcitedFace(canvas, center, paint);
        break;
      case 'angry':
        _drawAngryFace(canvas, center, paint);
        break;
      case 'sad':
        _drawSadFace(canvas, center, paint);
        break;
      case 'anxious':
        _drawAnxiousFace(canvas, center, paint);
        break;
      case 'tired':
        _drawTiredFace(canvas, center, paint);
        break;
      default:
        _drawCalmFace(canvas, center, paint);
    }
  }

  void _drawCalmFace(Canvas canvas, Offset center, Paint paint) {
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx - 20.h, center.dy - 10.h), width: 20.h, height: 8.h),
      0, 3.14, false, paint,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx + 20.h, center.dy - 10.h), width: 20.h, height: 8.h),
      0, 3.14, false, paint,
    );
    
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx, center.dy + 15.h), width: 30.h, height: 15.h),
      0, 3.14, false, paint,
    );
    
    paint.style = PaintingStyle.fill;
    paint.color = Colors.pink.withOpacity(0.3);
    canvas.drawCircle(Offset(center.dx - 25.h, center.dy + 10.h), 5.h, paint);
    canvas.drawCircle(Offset(center.dx + 25.h, center.dy + 10.h), 5.h, paint);
  }

  void _drawHappyFace(Canvas canvas, Offset center, Paint paint) {
    paint.style = PaintingStyle.stroke;
    paint.color = Colors.black;
    
    canvas.drawCircle(Offset(center.dx - 20.h, center.dy - 10.h), 6.h, paint);
    canvas.drawCircle(Offset(center.dx + 20.h, center.dy - 10.h), 6.h, paint);
    
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(Offset(center.dx - 20.h, center.dy - 10.h), 3.h, paint);
    canvas.drawCircle(Offset(center.dx + 20.h, center.dy - 10.h), 3.h, paint);
    
    paint.style = PaintingStyle.stroke;
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx, center.dy + 15.h), width: 40.h, height: 20.h),
      0, 3.14, false, paint,
    );
  }

  void _drawExcitedFace(Canvas canvas, Offset center, Paint paint) {
    paint.style = PaintingStyle.stroke;
    paint.color = Colors.black;
    
    canvas.drawCircle(Offset(center.dx - 20.h, center.dy - 10.h), 8.h, paint);
    canvas.drawCircle(Offset(center.dx + 20.h, center.dy - 10.h), 8.h, paint);
    
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(Offset(center.dx - 20.h, center.dy - 10.h), 4.h, paint);
    canvas.drawCircle(Offset(center.dx + 20.h, center.dy - 10.h), 4.h, paint);
    
    paint.style = PaintingStyle.stroke;
    canvas.drawCircle(Offset(center.dx, center.dy + 15.h), 12.h, paint);
  }

  void _drawAngryFace(Canvas canvas, Offset center, Paint paint) {
    paint.style = PaintingStyle.stroke;
    paint.color = Colors.black;
    
    canvas.drawLine(
      Offset(center.dx - 30.h, center.dy - 25.h),
      Offset(center.dx - 10.h, center.dy - 20.h),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx + 10.h, center.dy - 20.h),
      Offset(center.dx + 30.h, center.dy - 25.h),
      paint,
    );
    
    canvas.drawLine(
      Offset(center.dx - 25.h, center.dy - 10.h),
      Offset(center.dx - 15.h, center.dy - 10.h),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx + 15.h, center.dy - 10.h),
      Offset(center.dx + 25.h, center.dy - 10.h),
      paint,
    );
    
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx, center.dy + 15.h), width: 30.h, height: 15.h),
      3.14, 3.14, false, paint,
    );
  }

  void _drawSadFace(Canvas canvas, Offset center, Paint paint) {
    paint.style = PaintingStyle.stroke;
    paint.color = Colors.black;
    
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx - 20.h, center.dy - 10.h), width: 15.h, height: 8.h),
      0, 3.14, false, paint,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx + 20.h, center.dy - 10.h), width: 15.h, height: 8.h),
      0, 3.14, false, paint,
    );
    
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx, center.dy + 15.h), width: 30.h, height: 15.h),
      3.14, 3.14, false, paint,
    );
  }

  void _drawAnxiousFace(Canvas canvas, Offset center, Paint paint) {
    paint.style = PaintingStyle.stroke;
    paint.color = Colors.black;
    
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx - 20.h, center.dy - 25.h), width: 15.h, height: 8.h),
      0, 3.14, false, paint,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx + 20.h, center.dy - 25.h), width: 15.h, height: 8.h),
      0, 3.14, false, paint,
    );
    
    canvas.drawCircle(Offset(center.dx - 20.h, center.dy - 10.h), 7.h, paint);
    canvas.drawCircle(Offset(center.dx + 20.h, center.dy - 10.h), 7.h, paint);
    
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(Offset(center.dx - 20.h, center.dy - 12.h), 3.h, paint);
    canvas.drawCircle(Offset(center.dx + 20.h, center.dy - 12.h), 3.h, paint);
    
    paint.style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(center.dx - 10.h, center.dy + 20.h),
      Offset(center.dx + 10.h, center.dy + 20.h),
      paint,
    );
  }

  void _drawTiredFace(Canvas canvas, Offset center, Paint paint) {
    paint.style = PaintingStyle.stroke;
    paint.color = Colors.black;
    
    canvas.drawLine(
      Offset(center.dx - 25.h, center.dy - 8.h),
      Offset(center.dx - 15.h, center.dy - 8.h),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx + 15.h, center.dy - 8.h),
      Offset(center.dx + 25.h, center.dy - 8.h),
      paint,
    );
    
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx, center.dy + 15.h), width: 25.h, height: 20.h),
      0, 3.14, false, paint,
    );
    
    canvas.drawLine(
      Offset(center.dx - 20.h, center.dy - 2.h),
      Offset(center.dx - 10.h, center.dy - 2.h),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx + 10.h, center.dy - 2.h),
      Offset(center.dx + 20.h, center.dy - 2.h),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
