import '../../../core/app_export.dart';
import '../controller/app_navigation_controller.dart';
class AppNavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AppNavigationController());
  }
}