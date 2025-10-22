import '../../../core/app_export.dart';
import '../controller/training_calendar_controller.dart';
/// A binding class for the TrainingCalendarScreen.
///
/// This class ensures that the TrainingCalendarController is created when the
/// TrainingCalendarScreen is first loaded.
class TrainingCalendarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TrainingCalendarController());
  }
}