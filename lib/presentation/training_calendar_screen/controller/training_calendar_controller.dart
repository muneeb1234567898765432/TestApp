import '../../../core/app_export.dart';
import '../models/training_calendar_initial_model.dart';
import '../models/training_calendar_model.dart';
/// A controller class for the TrainingCalendarScreen.
///
/// This class manages the state of the TrainingCalendarScreen, including the
/// current trainingCalendarModelObj
class TrainingCalendarController extends GetxController {
  Rx<TrainingCalendarModel> trainingCalendarModelObj =
      TrainingCalendarModel().obs;
  Rx<TrainingCalendarInitialModel> trainingCalendarInitialModelObj =
      TrainingCalendarInitialModel().obs;
}