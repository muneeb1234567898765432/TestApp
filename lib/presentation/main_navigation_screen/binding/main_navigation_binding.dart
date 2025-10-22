import '../controller/main_navigation_controller.dart';
import '../../home_screen/binding/home_screen_binding.dart';
import '../../training_calendar_screen/binding/training_calendar_binding.dart';
import '../../mood_calm_page/binding/mood_calm_binding.dart';
import '../../../core/app_export.dart';

class MainNavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainNavigationController());
    // Initialize all screen bindings
    HomeScreenBinding().dependencies();
    TrainingCalendarBinding().dependencies();
    MoodCalmBinding().dependencies();
  }
}
