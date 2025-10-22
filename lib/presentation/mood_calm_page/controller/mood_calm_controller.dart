import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../models/mood_calm_model.dart';

/// A controller class for the MoodCalmPage.
///
/// This class manages the state of the MoodCalmPage, including the
/// current moodCalmModelObj
class MoodCalmController extends GetxController {
  MoodCalmController(this.moodCalmModelObj);
  Rx<MoodCalmModel> moodCalmModelObj;

  // Mood management
  RxDouble indicatorAngle = 0.0.obs; // Angle in degrees (0-360)
  RxString currentMood = "Peaceful".obs;
  RxString currentMoodDescription = "Feeling serene and tranquil".obs;

  // Mood data - mapped to face images with new colors
  final List<Map<String, dynamic>> moods = [
    {
      'name': 'Peaceful',
      'description': 'Feeling serene and tranquil',
      'angle': 0.0,
      'color': Color.fromRGBO(110, 185, 173, 1), // Teal
      'faceColor': Color(0xFFFFE0B2), // Light peach
      'faceImage': 0, // face1.png
    },
    {
      'name': 'Happy',
      'description': 'Feeling joyful and energetic',
      'angle': 90.0,
      'color': Color.fromRGBO(201, 187, 239, 1), // Purple
      'faceColor': Color(0xFFFFE0B2), // Light peach
      'faceImage': 1, // face2.png
    },
    {
      'name': 'Content',
      'description': 'Feeling satisfied and fulfilled',
      'angle': 180.0,
      'color': Color.fromRGBO(242, 141, 179, 1), // Pink
      'faceColor': Color(0xFFFFE0B2), // Light peach
      'faceImage': 2, // face3.png.png
    },
    {
      'name': 'Calm',
      'description': 'Feeling relaxed and at ease',
      'angle': 270.0,
      'color': Color.fromRGBO(249, 153, 85, 1), // Orange
      'faceColor': Color(0xFFC5CAE9), // Light indigo
      'faceImage': 3, // face4.png.png
    },
  ];

  @override
  void onInit() {
    super.onInit();
    // Initialize with calm mood
    updateMood(0.0);
  }

  void updateMood(double angle) {
    indicatorAngle.value = angle;
    
    // Find the closest mood based on angle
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

  // Helper method to calculate the shortest angle difference
  double _getAngleDifference(double angle1, double angle2) {
    double diff = (angle1 - angle2).abs();
    return diff > 180 ? 360 - diff : diff;
  }

  void onIndicatorDrag(double angle) {
    updateMood(angle);
  }
}