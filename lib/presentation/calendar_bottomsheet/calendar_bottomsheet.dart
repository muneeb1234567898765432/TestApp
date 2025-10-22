import 'package:flutter/material.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import '../../core/app_export.dart';
import 'controller/calendar_controller.dart';
import 'widgets/custom_calendar_with_border.dart';
// ignore_for_file: must_be_immutable
class CalendarBottomsheet extends StatelessWidget {
  CalendarBottomsheet(this.controller, {Key? key}) : super(key: key);
  CalendarController controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 16.h),
      decoration: BoxDecoration(
        color: appTheme.black900,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.h),
          topRight: Radius.circular(32.h),
        ),
      ),
      child: Column(
        spacing: 24,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top drag handle
          Center(
            child: SizedBox(width: 60.h, child: Divider(color: appTheme.gray200)),
          ),
          SizedBox(
            width: double.maxFinite,
            child: Obx(
              () => SizedBox(
                height: 310.h,
                width: 390.h,
                child: CustomCalendarWithBorder(
                  selectedDates: controller.selectedDatesFromCalendar.value,
                  onValueChanged: (dates) {
                    controller.onDateSelected(dates);
                  },
                  config: CalendarDatePicker2Config(
                    calendarType: CalendarDatePicker2Type.single,
                    firstDate: DateTime(DateTime.now().year - 5),
                    lastDate: DateTime(DateTime.now().year + 5),
                    selectedDayHighlightColor: Colors.transparent,
                    firstDayOfWeek: 1,
                    weekdayLabelTextStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Mulish',
                      fontWeight: FontWeight.w700,
                      fontSize: 12.fSize,
                    ),
                    selectedDayTextStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Mulish',
                      fontWeight: FontWeight.w700,
                      fontSize: 16.fSize,
                    ),
                    dayTextStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Mulish',
                      fontWeight: FontWeight.w400,
                      fontSize: 16.fSize,
                    ),
                    monthTextStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Mulish',
                      fontWeight: FontWeight.w600,
                      fontSize: 18.fSize,
                    ),
                    yearTextStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Mulish',
                      fontWeight: FontWeight.w600,
                      fontSize: 18.fSize,
                    ),
                    weekdayLabels: [
                      "MON",
                      "TUE", 
                      "WED",
                      "THU",
                      "FRI",
                      "SAT",
                      "SUN",
                    ],
                    dayBorderRadius: BorderRadius.circular(20.h),
                    controlsHeight: 50.h,
                    controlsTextStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Mulish',
                      fontWeight: FontWeight.w600,
                      fontSize: 18.fSize,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}