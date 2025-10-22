import '../../../core/app_export.dart';
import '../models/calendar_model.dart';
import '../../home_screen/controller/home_screen_controller.dart';
class CalendarController extends GetxController {
  Rx<CalendarModel> calendarModelObj = CalendarModel().obs;
  Rx<List<DateTime?>> selectedDatesFromCalendar = Rx([]);
  
  @override
  void onInit() {
    super.onInit();
    selectedDatesFromCalendar.value = [DateTime.now()];
  }
  
  void onDateSelected(List<DateTime?> dates) {
    selectedDatesFromCalendar.value = dates;
    if (dates.isNotEmpty && dates.first != null) {
      final homeController = Get.find<HomeScreenController>();
      homeController.updateSelectedDate(dates.first!);
    }
  }
}