import 'package:flutter/material.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import '../../../core/app_export.dart';

class CustomCalendarWithBorder extends StatelessWidget {
  final List<DateTime?> selectedDates;
  final Function(List<DateTime?>) onValueChanged;
  final CalendarDatePicker2Config config;

  const CustomCalendarWithBorder({
    Key? key,
    required this.selectedDates,
    required this.onValueChanged,
    required this.config,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CalendarDatePicker2(
          config: config,
          value: selectedDates,
          onValueChanged: onValueChanged,
        ),
        // Custom overlay for selected date border
        if (selectedDates.isNotEmpty && selectedDates.first != null)
          _buildSelectedDateBorder(selectedDates.first!),
      ],
    );
  }

  Widget _buildSelectedDateBorder(DateTime selectedDate) {
    return Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(
          painter: SelectedDateBorderPainter(
            selectedDate: selectedDate,
            borderColor: appTheme.greenA70001,
            borderWidth: 2.h,
          ),
        ),
      ),
    );
  }
}

class SelectedDateBorderPainter extends CustomPainter {
  final DateTime selectedDate;
  final Color borderColor;
  final double borderWidth;

  SelectedDateBorderPainter({
    required this.selectedDate,
    required this.borderColor,
    required this.borderWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Calculate the position of the selected date
    final firstDayOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    final firstWeekStart = firstDayOfMonth.subtract(Duration(days: firstDayOfMonth.weekday - 1));
    final daysSinceFirstWeek = selectedDate.difference(firstWeekStart).inDays;
    
    // Calculate grid position
    final row = (daysSinceFirstWeek / 7).floor();
    final col = daysSinceFirstWeek % 7;
    
    // Calculate cell size with precise measurements
    final cellWidth = size.width / 7;
    final cellHeight = (size.height - 80) / 6; // Account for header, controls, and spacing
    
    // Calculate center position with precise offset
    final centerX = (col + 0.5) * cellWidth;
    final centerY = 80 + (row + 0.5) * cellHeight; // 80 for header, controls, and spacing
    
    // Draw border circle with precise sizing
    final paint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;
    
    final radius = (cellWidth * 0.2).clamp(14.0, 16.0);
    canvas.drawCircle(Offset(centerX, centerY), radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is SelectedDateBorderPainter &&
        (oldDelegate.selectedDate != selectedDate ||
         oldDelegate.borderColor != borderColor ||
         oldDelegate.borderWidth != borderWidth);
  }
}
