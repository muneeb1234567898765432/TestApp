import '../../../core/app_export.dart';
import '../../../widgets/custom_bottom_bar.dart';

class MainNavigationController extends GetxController {
  RxInt selectedIndex = 0.obs;

  void onBottomNavigationChanged(BottomBarEnum type) {
    switch (type) {
      case BottomBarEnum.Nutrition:
        selectedIndex.value = 0;
        break;
      case BottomBarEnum.Plan:
        selectedIndex.value = 1;
        break;
      case BottomBarEnum.Mood:
        selectedIndex.value = 2;
        break;
      case BottomBarEnum.Profile:
        selectedIndex.value = 3;
        break;
    }
  }
}
