import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'controller/home_screen_controller.dart';
import 'widgets/my_insights_section.dart';
import '../calendar_bottomsheet/calendar_bottomsheet.dart';
import '../calendar_bottomsheet/controller/calendar_controller.dart';

class HomeScreen extends GetWidget<HomeScreenController> {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.black900,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.h),
            child: Column(
              children: [
                _buildTopBar(),
                SizedBox(height: 20.h),
                _buildDateSection(),
                SizedBox(height: 20.h),
                _buildCalendarSection(),
                SizedBox(height: 30.h),
                _buildWorkoutsSection(),
                SizedBox(height: 30.h),
                MyInsightsSection(controller: controller),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Top Bar Widget
  Widget _buildTopBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Bell icon on the left
          Icon(
            Icons.notifications_outlined,
            color: appTheme.gray200,
            size: 24.h,
          ),
          Builder(
            builder: (context) => GestureDetector(
              onTap: () => _showCalendarBottomSheet(context),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.h),
                decoration: BoxDecoration(
                  color: appTheme.blueGray900,
                  borderRadius: BorderRadius.circular(12.h),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() => Text(
                      "Week ${controller.currentWeek.value}/${controller.totalWeeks.value}",
                      style: CustomTextStyles.bodyMediumGray200,
                    )),
                    SizedBox(width: 4.h),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: appTheme.gray200,
                      size: 16.h,
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Empty space to balance the layout
          SizedBox(width: 24.h),
        ],
      ),
    );
  }

  /// Date Section Widget
  Widget _buildDateSection() {
    return Container(
      child: Row(
        children: [
          Obx(() => Text(
            "Today, ${controller.selectedDate.value.day} ${_getMonthName(controller.selectedDate.value.month)} ${controller.selectedDate.value.year}",
            style: CustomTextStyles.headlineSmallSemiBold,
          )),
        ],
      ),
    );
  }

  /// Calendar Section Widget
  Widget _buildCalendarSection() {
    return Builder(
      builder: (context) {
        return GestureDetector(
          onTap: () => _showCalendarBottomSheet(context),
          child: Container(
            height: 50.h,
            child: Obx(() {
              // Get the selected date
              final selectedDate = controller.selectedDate.value;
              final startOfWeek = selectedDate.subtract(Duration(days: selectedDate.weekday - 1));
              
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 7,
                itemBuilder: (context, index) {
                  final currentDate = startOfWeek.add(Duration(days: index));
                  final days = ['M', 'TU', 'W', 'TH', 'F', 'SA', 'SU'];
                  final dates = List.generate(7, (i) {
                    final date = startOfWeek.add(Duration(days: i));
                    return date.day.toString();
                  });
                  final isSelected = currentDate.day == selectedDate.day && 
                                    currentDate.month == selectedDate.month && 
                                    currentDate.year == selectedDate.year;
                
                  return Container(
                    width: 45.h,
                    margin: EdgeInsets.only(right: 12.h),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            days[index],
                            style: CustomTextStyles.bodyMediumGray200.copyWith(fontSize: 9.fSize),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Container(
                          height: 20.h,
                          width: 20.h,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                            border: isSelected ? Border.all(
                              color: appTheme.greenA70001,
                              width: 2.h,
                            ) : null,
                          ),
                          child: Center(
                            child: Text(
                              dates[index],
                              style: CustomTextStyles.bodyMediumGray200.copyWith(
                                color: isSelected ? Colors.white : appTheme.gray200,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                fontSize: 9.fSize,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h,),
                        if (isSelected)
                          Container(
                            margin: EdgeInsets.only(top: 1.h),
                            height: 4.h,
                            width: 4.h,
                            decoration: BoxDecoration(
                              color: appTheme.greenA70001,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        );
      },
    );
  }

  /// Workouts Section Widget
  Widget _buildWorkoutsSection() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Workouts",
                style: CustomTextStyles.headlineSmallSemiBold,
              ),
              // Temperature display
              Obx(() => Row(
                children: [
                  Icon(
                    controller.getWeatherIcon(),
                    color: controller.getWeatherIconColor(),
                    size: 20.h,
                  ),
                  SizedBox(width: 4.h),
                  Text(
                    "${controller.temperature.value}°",
                    style: CustomTextStyles.bodyMediumGray200,
                  ),
                ],
              )),
            ],
          ),
          SizedBox(height: 16.h),
          Obx(() => ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: controller.workouts.length,
            itemBuilder: (context, index) {
              final workout = controller.workouts[index];
              return _buildWorkoutCard(workout);
            },
          )),
        ],
      ),
    );
  }

  Widget _buildWorkoutCard(Map<String, dynamic> workout) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: appTheme.blueGray900,
        borderRadius: BorderRadius.circular(12.h),
        border: Border.all(
          color: appTheme.gray80001,
          width: 1.h,
        ),
      ),
      child: IntrinsicHeight( // ✅ gives height constraint to children
        child: Row(
          children: [

            Container(
              width: 12.h,
              decoration: BoxDecoration(
                color: Colors.cyanAccent,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.h),
                  bottomLeft: Radius.circular(12.h),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 14.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${workout['date']} - ${workout['duration']}",
                            style: CustomTextStyles.bodyMediumGray200,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            workout['type'] as String,
                            style: CustomTextStyles.titleLargeGray200,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward,
                      color: appTheme.gray200,
                      size: 20.h,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }







  /// Show Calendar Bottom Sheet
  void _showCalendarBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return CalendarBottomsheet(
          Get.put(CalendarController()),
        );
      },
      isScrollControlled: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
    );
  }

  /// Helper method to get month name
  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
}