import 'package:get/get.dart';
import 'package:test_task/presentation/mood_calm_page/models/mood_calm_model.dart';
import '../controller/mood_calm_controller.dart';

/// A binding class for the MoodCalmPage.
///
/// This class ensures that the MoodCalmController is created when the
/// MoodCalmPage is first loaded.
class MoodCalmBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MoodCalmController(MoodCalmModel().obs));
  }
}
