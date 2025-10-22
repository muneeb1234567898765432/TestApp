import 'package:get/get.dart';
import '../controller/home_screen_controller.dart';
import '../models/home_screen_model.dart';

/// A binding class for the HomeScreen.
///
/// This class ensures that the HomeScreenController is created when the
/// HomeScreen is first loaded.
class HomeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeScreenController());
  }
}
