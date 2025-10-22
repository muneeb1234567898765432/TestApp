import 'package:get/get.dart';
import '../controller/home_screen_controller.dart';
import '../models/home_screen_model.dart';

class HomeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeScreenController());
  }
}
