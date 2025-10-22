import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../controller/mood_calm_controller.dart';
import 'animated_indicator_button.dart';
import 'animated_face_widget.dart';

class MoodWheelWidget extends StatelessWidget {
  final MoodCalmController controller;

  const MoodWheelWidget({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GestureDetector(
        onPanStart: (details) {
          // Start tracking drag
        },
        onPanUpdate: (details) {
          final center = Offset(140.h, 140.h);
          final localPosition = details.localPosition - center;
          // Calculate angle from center to touch point
          final angle = (atan2(localPosition.dy, localPosition.dx) * 180 / pi) + 90;
          // Normalize angle to 0-360 range
          final normalizedAngle = (angle % 360 + 360) % 360;
          controller.onIndicatorDrag(normalizedAngle);
        },
        onPanEnd: (details) {
          // End tracking drag
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Color wheel background
            Container(
              width: 270.h,
              height: 280.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    Color.fromRGBO(110, 185, 173, 1), // Teal
                    Color.fromRGBO(201, 187, 239, 1), // Purple
                    Color.fromRGBO(242, 141, 179, 1), // Pink
                    Color.fromRGBO(249, 153, 85, 1),  // Orange
                    Color.fromRGBO(110, 185, 173, 1), // Back to Teal
                  ],
                  stops: [0.0, 0.25, 0.5, 0.75, 1.0],
                ),
              ),
            ),
          
          // Face area inside the center
          Container(
            width: 200.h,
            height: 200.h,
            decoration: BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: AnimatedFaceWidget(
                mood: controller.currentMood.value,
                faceColor: _getCurrentMoodColor(),
                angle: controller.indicatorAngle.value,
              ),
            ),
          ),
          
          // Animated draggable indicator
          AnimatedIndicatorButton(
            position: _getIndicatorOffset(),
            isDragging: false, // You can track dragging state if needed
          ),
          ],
        ),
      );
    });
  }


  Color _getCurrentMoodColor() {
    final currentMoodData = controller.moods.firstWhere(
      (mood) => mood['name'] == controller.currentMood.value,
      orElse: () => controller.moods[0],
    );
    return currentMoodData['faceColor'];
  }

  Offset _getIndicatorOffset() {
    final angle = controller.indicatorAngle.value * pi / 180;
    final radius = 130.h; // Distance from center
    final x = radius * cos(angle);
    final y = radius * sin(angle);
    return Offset(x, y);
  }
}
