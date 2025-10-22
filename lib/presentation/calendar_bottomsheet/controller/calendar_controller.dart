import '../../../core/app_export.dart';
import '../models/calendar_model.dart';
import '../../home_screen/controller/home_screen_controller.dart';
/// A controller class for the CalendarBottomsheet.
///
/// This class manages the state of the CalendarBottomsheet, including the
/// current calendarModelObj
class CalendarController extends GetxController {
  Rx<CalendarModel> calendarModelObj = CalendarModel().obs;
  Rx<List<DateTime?>> selectedDatesFromCalendar = Rx([]);
  
  @override
  void onInit() {
    super.onInit();
    // Initialize with current date selected
    selectedDatesFromCalendar.value = [DateTime.now()];
  }
  
  // Method to handle date selection
  void onDateSelected(List<DateTime?> dates) {
    selectedDatesFromCalendar.value = dates;
    if (dates.isNotEmpty && dates.first != null) {
      // Update home screen controller with selected date
      final homeController = Get.find<HomeScreenController>();
      homeController.updateSelectedDate(dates.first!);
    }
  }
}