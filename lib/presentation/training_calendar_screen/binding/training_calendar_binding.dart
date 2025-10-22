import '../../../core/app_export.dart';
import '../controller/training_calendar_controller.dart';
class TrainingCalendarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TrainingCalendarController());
  }
}