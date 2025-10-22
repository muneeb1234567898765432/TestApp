import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_subtitle.dart';
import '../../widgets/app_bar/appbar_title.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import 'controller/training_calendar_controller.dart';
// ignore_for_file: must_be_immutable
class TrainingCalendarInitialPage extends StatefulWidget {
  TrainingCalendarInitialPage({Key? key}) : super(key: key);
  
  @override
  State<TrainingCalendarInitialPage> createState() => _TrainingCalendarInitialPageState();
}

class _TrainingCalendarInitialPageState extends State<TrainingCalendarInitialPage> {
  TrainingCalendarController controller = Get.put(TrainingCalendarController());
  
  // Track which day has which workout
  Map<String, Map<String, dynamic>?> workoutAssignments = {
    'Mon': {
      'type': 'Arms Workout',
      'title': 'Arm Blaster',
      'duration': '25m - 30m',
      'color': 0xFF4CAF50, // Green
      'icon': Icons.fitness_center,
    },
    'Tue': null,
    'Wed': null,
    'Thu': {
      'type': 'Leg Workout',
      'title': 'Leg Day Blitz',
      'duration': '25m - 30m',
      'color': 0xFF66B2FF, // Light blue
      'icon': Icons.person,
    },
    'Fri': null,
    'Sat': null,
    'Sun': null,
  };
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      decoration: AppDecoration.fillBlack,
      child: Column(
        children: [
          SizedBox(width: double.maxFinite, child: _buildAppBar()),
          Expanded(
            child: SingleChildScrollView(
              child: SizedBox(
                width: double.maxFinite,
                child: Column(
                  spacing: 24,
                  children: [
                    SizedBox(height: 24.h),
                    Container(
                      width: double.maxFinite,
                      decoration: AppDecoration.fillBlack.copyWith(
                        borderRadius: BorderRadiusStyle.roundedBorder8,
                      ),
                      child: Column(
                        spacing: 16,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildWeekSummaryColumn(),
                          Container(
                            width: double.maxFinite,
                            margin: EdgeInsets.symmetric(horizontal: 24.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildDayRow("Mon", "8"),
                                SizedBox(height: 4.h),
                                SizedBox(
                                  width: double.maxFinite,
                                  child: Divider(color: appTheme.blueGray900),
                                ),
                                SizedBox(height: 14.h),
                                _buildDayRow("Tue", "9"),
                                SizedBox(height: 12.h),
                                SizedBox(
                                  width: double.maxFinite,
                                  child: Divider(color: appTheme.blueGray900),
                                ),
                                SizedBox(height: 14.h),
                                _buildDayRow("Wed", "10"),
                                SizedBox(height: 12.h),
                                SizedBox(
                                  width: double.maxFinite,
                                  child: Divider(color: appTheme.blueGray900),
                                ),
                                SizedBox(height: 2.h),
                                _buildDayRow("Thu", "11"),
                                SizedBox(height: 4.h),
                                SizedBox(
                                  width: double.maxFinite,
                                  child: Divider(color: appTheme.blueGray900),
                                ),
                                SizedBox(height: 14.h),
                                _buildDayRow("Fri", "12"),
                                SizedBox(height: 12.h),
                                SizedBox(
                                  width: double.maxFinite,
                                  child: Divider(color: appTheme.blueGray900),
                                ),
                                SizedBox(height: 14.h),
                                _buildDayRow("Sat", "13"),
                                SizedBox(height: 12.h),
                                SizedBox(
                                  width: double.maxFinite,
                                  child: Divider(color: appTheme.blueGray900),
                                ),
                                SizedBox(height: 14.h),
                                _buildDayRow("Sun", "14"),
                              ],
                            ),
                          ),
                          SizedBox(height: 12.h),
                        ],
                      ),
                    ),
                    Container(
                      width: double.maxFinite,
                      decoration: AppDecoration.fillBlack.copyWith(
                        borderRadius: BorderRadiusStyle.roundedBorder8,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildNextWeekSummaryColumn(),
                          SizedBox(height: 12.h),
                          SizedBox(
                            width: double.maxFinite,
                            child: Divider(indent: 24.h, endIndent: 24.h),
                          ),
                          SizedBox(height: 90.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  /// Build day row with drag and drop functionality
  Widget _buildDayRow(String day, String date) {
    final workout = workoutAssignments[day];
    
    return Row(
      children: [
        // Day and date column
        Column(
          spacing: 2,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(day, style: CustomTextStyles.titleSmallBluegray600),
            Text(
              date,
              style: CustomTextStyles.titleLargeGray200,
            ),
          ],
        ),
        // // Vertical line
        // Container(
        //   width: 1.h,
        //   height: 40.h,
        //   color: Colors.white,
        //   margin: EdgeInsets.only(left: 12.h, right: 8.h),
        // ),
        // Drag handle
        // Container(
        //   width: 4.h,
        //   height: 20.h,
        //   decoration: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: BorderRadius.circular(2.h),
        //   ),
        //   margin: EdgeInsets.only(right: 8.h),
        // ),
        // Workout card or empty space
        SizedBox(width: 14.h,),
        Expanded(
          child: workout != null 
            ? _buildDraggableWorkoutCard(day, workout)
            : _buildDropZone(day),
        ),
      ],
    );
  }

  /// Build draggable workout card
  Widget _buildDraggableWorkoutCard(String day, Map<String, dynamic> workout) {
    return Draggable<Map<String, dynamic>>(
      data: workout,
      feedback: Material(
        color: Colors.transparent,
        child: Container(
          width: 200.h,
          padding: EdgeInsets.all(12.h),
          decoration: BoxDecoration(
            color: appTheme.blueGray900,
            borderRadius: BorderRadius.circular(8.h),
            border: Border(
              left: BorderSide(
                color: Colors.white, // white line on start
                width: 4.h,          // thickness of border line
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10.h,
                offset: Offset(0, 5.h),
              ),
            ],
          ),
          child: _buildWorkoutCardContent(workout),
        ),
      ),
      childWhenDragging: Container(
        height: 60.h,
        decoration: BoxDecoration(
          color: appTheme.blueGray900.withOpacity(0.3),
          borderRadius: BorderRadius.circular(8.h),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: Center(
          child: Text(
            "Drop workout here",
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 12.fSize,
            ),
          ),
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(12.h),
        decoration: BoxDecoration(
          color: appTheme.blueGray900,
          borderRadius: BorderRadius.circular(8.h),
          border: Border(
            left: BorderSide(
              color: Colors.white, // only left border
              width: 4.h,
            ),
          ),
        ),
        child: _buildWorkoutCardContent(workout),
      ),
    );
  }


  /// Build drop zone for empty days
  Widget _buildDropZone(String day) {
    return DragTarget<Map<String, dynamic>>(
      onAccept: (workout) {
        setState(() {
          // Remove workout from its current day
          for (String key in workoutAssignments.keys) {
            if (workoutAssignments[key] == workout) {
              workoutAssignments[key] = null;
            }
          }
          // Add workout to new day
          workoutAssignments[day] = workout;
        });
      },
      builder: (context, candidateData, rejectedData) {
        return Container(
          height: 60.h,
          decoration: BoxDecoration(
            color: candidateData.isNotEmpty 
              ? appTheme.blueGray900.withOpacity(0.5)
              : Colors.transparent,
            borderRadius: BorderRadius.circular(8.h),
            border: candidateData.isNotEmpty 
              ? Border.all(color: appTheme.greenA70001, width: 2.h)
              : null,
          ),
          child: candidateData.isNotEmpty
            ? Center(
                child: Text(
                  "Drop here",
                  style: TextStyle(
                    color: appTheme.greenA70001,
                    fontSize: 12.fSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            : null,
        );
      },
    );
  }

  /// Build workout card content
  Widget _buildWorkoutCardContent(Map<String, dynamic> workout) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Workout type tag
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.h),
          decoration: BoxDecoration(
            color: Color(workout['color']),
            borderRadius: BorderRadius.circular(4.h),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (workout['icon'] != null) ...[
                Icon(
                  workout['icon'],
                  color: Colors.white,
                  size: 12.h,
                ),
                SizedBox(width: 4.h),
              ],
              Text(
                workout['type'],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12.fSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        // Workout details
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              workout['title'],
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.fSize,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              workout['duration'],
              style: TextStyle(
                color: appTheme.gray200,
                fontSize: 14.fSize,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Common widget
  Widget _buildNextWeekSummaryRow({
    required String eventDate,
    required String eventDuration,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          eventDate,
          style: theme.textTheme.bodyLarge!.copyWith(
            color: appTheme.blueGray400,
          ),
        ),
        Text(
          eventDuration,
          style: theme.textTheme.bodyLarge!.copyWith(
            color: appTheme.blueGray400,
          ),
        ),
      ],
    );
  }
  /// Section Widget
  PreferredSizeWidget _buildAppBar() {
    return CustomAppBar(
      title: AppbarTitle(
        text: "msg_training_calendar".tr,
        margin: EdgeInsets.only(left: 24.h),
      ),
      actions: [
        AppbarSubtitle(
          text: "lbl_save".tr,
          margin: EdgeInsets.only(right: 24.h),
        ),
      ],
    );
  }
  /// Section Widget
  Widget _buildWeekSummaryColumn() {
    return SizedBox(
      width: double.maxFinite,
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 4.h),
            decoration: AppDecoration.outlinePrimaryContainer,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8.h),
                Text("lbl_week_2_8".tr, style: theme.textTheme.titleMedium),
                SizedBox(
                  width: double.maxFinite,
                  child: _buildNextWeekSummaryRow(
                    eventDate: "lbl_december_8_14".tr,
                    eventDuration: "lbl_total_60min".tr,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  /// Section Widget
  Widget _buildNextWeekSummaryColumn() {
    return SizedBox(
      width: double.maxFinite,
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 4.h),
            decoration: AppDecoration.outlineTeal40001,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8.h),
                Text("lbl_week_2".tr, style: theme.textTheme.titleMedium),
                SizedBox(
                  width: double.maxFinite,
                  child: _buildNextWeekSummaryRow(
                    eventDate: "lbl_december_14_22".tr,
                    eventDuration: "lbl_total_60min".tr,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}