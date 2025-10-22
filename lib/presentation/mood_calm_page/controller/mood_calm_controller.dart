import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../models/mood_calm_model.dart';

class MoodCalmController extends GetxController {
  MoodCalmController(this.moodCalmModelObj);
  Rx<MoodCalmModel> moodCalmModelObj;

  RxDouble indicatorAngle = 0.0.obs;
  RxString currentMood = "Peaceful".obs;
  RxString currentMoodDescription = "Feeling serene and tranquil".obs;

  final List<Map<String, dynamic>> moods = [
    {
      'name': 'Peaceful',
      'description': 'Feeling serene and tranquil',
      'angle': 0.0,
      'color': Color.fromRGBO(110, 185, 173, 1),
      'faceColor': Color(0xFFFFE0B2),
      'faceImage': 0,
    },
    {
      'name': 'Happy',
      'description': 'Feeling joyful and energetic',
      'angle': 90.0,
      'color': Color.fromRGBO(201, 187, 239, 1),
      'faceColor': Color(0xFFFFE0B2),
      'faceImage': 1,
    },
    {
      'name': 'Content',
      'description': 'Feeling satisfied and fulfilled',
      'angle': 180.0,
      'color': Color.fromRGBO(242, 141, 179, 1),
      'faceColor': Color(0xFFFFE0B2),
      'faceImage': 2,
    },
    {
      'name': 'Calm',
      'description': 'Feeling relaxed and at ease',
      'angle': 270.0,
      'color': Color.fromRGBO(249, 153, 85, 1),
      'faceColor': Color(0xFFC5CAE9),
      'faceImage': 3,
    },
  ];

  @override
  void onInit() {
    super.onInit();
    updateMood(0.0);
  }

  void updateMood(double angle) {
    indicatorAngle.value = angle;
    
    Map<String, dynamic> closestMood = moods[0];
    double minDifference = _getAngleDifference(angle, moods[0]['angle']);
    
    for (var mood in moods) {
      double difference = _getAngleDifference(angle, mood['angle']);
      if (difference < minDifference) {
        minDifference = difference;
        closestMood = mood;
      }
    }
    
    currentMood.value = closestMood['name'];
    currentMoodDescription.value = closestMood['description'];
  }

  double _getAngleDifference(double angle1, double angle2) {
    double diff = (angle1 - angle2).abs();
    return diff > 180 ? 360 - diff : diff;
  }

  void onIndicatorDrag(double angle) {
    updateMood(angle);
  }
}