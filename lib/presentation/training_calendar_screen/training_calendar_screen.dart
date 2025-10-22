import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../mood_calm_page/mood_calm_page.dart';
import 'training_calendar_initial_page.dart';
import 'controller/training_calendar_controller.dart'; // ignore_for_file: must_be_immutable
class TrainingCalendarScreen extends GetWidget<TrainingCalendarController> {
  const TrainingCalendarScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.black900,
      body: SafeArea(
        child: Navigator(
          key: Get.nestedKey(1),
          initialRoute: AppRoutes.trainingCalendarInitialPage,
          onGenerateRoute:
              (routeSetting) => GetPageRoute(
                page: () => getCurrentPage(routeSetting.name!),
                transition: Transition.noTransition,
              ),
        ),
      ),
    );
  }
  ///Handling page based on route
  Widget getCurrentPage(String currentRoute) {
    switch (currentRoute) {
      case AppRoutes.trainingCalendarInitialPage:
        return TrainingCalendarInitialPage();
      case AppRoutes.moodCalmPage:
        return MoodCalmPage();
      default:
        return TrainingCalendarInitialPage();
    }
  }
}