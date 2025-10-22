import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../models/home_screen_model.dart';

class HomeScreenController extends GetxController {
  Rx<HomeScreenModel> homeScreenModelObj = HomeScreenModel().obs;
  
  RxInt currentWeek = 1.obs;
  RxInt totalWeeks = 4.obs;
  RxInt caloriesConsumed = 550.obs;
  RxInt caloriesRemaining = 1950.obs;
  RxInt totalCalories = 2500.obs;
  RxDouble currentWeight = 75.0.obs;
  RxDouble weightChange = 1.6.obs;
  RxInt hydrationPercentage = 0.obs;
  RxInt waterIntake = 0.obs; // in ml
  
  Rx<DateTime> selectedDate = DateTime.now().obs;
  
  RxInt temperature = 0.obs;
  RxBool isDayTime = true.obs;
  RxString weatherCondition = "sunny".obs;
  
  RxList<Map<String, dynamic>> workouts = <Map<String, dynamic>>[
    {
      'date': 'December 22',
      'duration': '25m - 30m',
      'type': 'Upper Body',
      'color': Color(0XFF32A9B6),
    }
  ].obs;
  
  @override
  void onInit() {
    super.onInit();
    _updateWeekCalculation();
    _updateWeatherData();
    _startWeatherTimer();
  }
  
  Timer? _weatherTimer;
  
  void _startWeatherTimer() {
    _weatherTimer = Timer.periodic(Duration(minutes: 1), (timer) {
      _updateWeatherData();
    });
  }
  
  @override
  void onClose() {
    _weatherTimer?.cancel();
    super.onClose();
  }
  
  void _updateWeatherData() {
    final now = DateTime.now();
    final hour = now.hour;
    
    isDayTime.value = hour >= 6 && hour < 18;
    
    _getRealTemperature();
    
    _getRealWeatherCondition();
  }
  
  void _getRealTemperature() {
    final now = DateTime.now();
    final hour = now.hour;
    final month = now.month;
    
    int baseTemp = 20; // Default base temperature
    
    if (month >= 12 || month <= 2) {
      baseTemp = 5; // Winter
    } else if (month >= 3 && month <= 5) {
      baseTemp = 15; // Spring
    } else if (month >= 6 && month <= 8) {
      baseTemp = 25; // Summer
    } else if (month >= 9 && month <= 11) {
      baseTemp = 18; // Fall
    }
    
    if (isDayTime.value) {
      temperature.value = baseTemp + (hour - 6) * 2; // Warmer during day
    } else {
      temperature.value = baseTemp - 10; // Colder at night
    }
    
    temperature.value = temperature.value.clamp(-10, 40);
  }
  
  void _getRealWeatherCondition() {
    final now = DateTime.now();
    final hour = now.hour;
    
    if (isDayTime.value) {
      if (hour >= 6 && hour < 10) {
        weatherCondition.value = "sunny";
      } else if (hour >= 10 && hour < 14) {
        weatherCondition.value = "partly_cloudy";
      } else if (hour >= 14 && hour < 18) {
        weatherCondition.value = "cloudy";
      }
    } else {
      weatherCondition.value = "clear_night";
    }
  }
  
  IconData getWeatherIcon() {
    switch (weatherCondition.value) {
      case "sunny":
        return Icons.wb_sunny;
      case "partly_cloudy":
        return Icons.wb_cloudy;
      case "cloudy":
        return Icons.cloud;
      case "clear_night":
        return Icons.nightlight_round;
      default:
        return isDayTime.value ? Icons.wb_sunny : Icons.nightlight_round;
    }
  }
  
  Color getWeatherIconColor() {
    switch (weatherCondition.value) {
      case "sunny":
        return appTheme.orange300;
      case "partly_cloudy":
        return appTheme.gray200;
      case "cloudy":
        return appTheme.blueGray300;
      case "clear_night":
        return appTheme.blueGray300;
      default:
        return isDayTime.value ? appTheme.orange300 : appTheme.blueGray300;
    }
  }
  
  void _updateWeekCalculation() {
    final date = selectedDate.value;
    final firstDayOfMonth = DateTime(date.year, date.month, 1);
    final lastDayOfMonth = DateTime(date.year, date.month + 1, 0);
    
    final firstWeekStart = firstDayOfMonth.subtract(Duration(days: firstDayOfMonth.weekday - 1));
    final lastWeekEnd = lastDayOfMonth.add(Duration(days: 7 - lastDayOfMonth.weekday));
    final totalDays = lastWeekEnd.difference(firstWeekStart).inDays;
    totalWeeks.value = (totalDays / 7).ceil();
    
    final daysSinceFirstWeek = date.difference(firstWeekStart).inDays;
    currentWeek.value = (daysSinceFirstWeek / 7).floor() + 1;
  }
  
  void updateSelectedDate(DateTime newDate) {
    selectedDate.value = newDate;
    _updateWeekCalculation();
  }
  
  void updateCalories(int consumed) {
    caloriesConsumed.value = consumed;
    caloriesRemaining.value = totalCalories.value - consumed;
  }
  
  void updateWeight(double weight) {
    weightChange.value = weight - currentWeight.value;
    currentWeight.value = weight;
  }
  
  void updateHydration(int ml) {
    waterIntake.value += ml;
    hydrationPercentage.value = ((waterIntake.value / 2000) * 100).round();
  }
  
  void addWorkout(Map<String, dynamic> workout) {
    workouts.add(workout);
  }
  
  void changeWeek(int week) {
    currentWeek.value = week;
  }
}