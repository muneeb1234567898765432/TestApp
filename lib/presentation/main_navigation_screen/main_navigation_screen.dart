import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../home_screen/home_screen.dart';
import '../training_calendar_screen/training_calendar_initial_page.dart';
import '../mood_calm_page/mood_calm_page.dart';
import '../profile_screen/profile_screen.dart';
import 'controller/main_navigation_controller.dart';

class MainNavigationScreen extends GetWidget<MainNavigationController> {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.black900,
      body: Obx(() => _getCurrentPage()),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  /// Get current page based on selected index
  Widget _getCurrentPage() {
    switch (controller.selectedIndex.value) {
      case 0: // Nutrition
        return HomeScreen();
      case 1: // Plan
        return TrainingCalendarInitialPage();
      case 2: // Mood
        return MoodCalmPage();
      case 3: // Profile
        return ProfileScreen();
      default:
        return HomeScreen();
    }
  }

  /// Bottom Bar Widget
  Widget _buildBottomBar() {
    return SizedBox(
      width: double.maxFinite,
      child: CustomBottomBar(
        selectedIndex: controller.selectedIndex,
        onChanged: (BottomBarEnum type) {
          controller.onBottomNavigationChanged(type);
        },
      ),
    );
  }
}
