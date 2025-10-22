import 'dart:ui';

import '../../../core/app_export.dart';

class HomeScreenModel {
  int currentWeek = 1;
  int totalWeeks = 4;
  int caloriesConsumed = 550;
  int caloriesRemaining = 1950;
  int totalCalories = 2500;
  double currentWeight = 75.0;
  double weightChange = 1.6;
  int hydrationPercentage = 0;
  int waterIntake = 0; // in ml
  
  DateTime selectedDate = DateTime(2024, 12, 22);
  
  List<Map<String, dynamic>> workouts = [
    {
      'date': 'December 22',
      'duration': '25m - 30m',
      'type': 'Upper Body',
      'color': Color(0XFF32A9B6),
    }
  ];
}