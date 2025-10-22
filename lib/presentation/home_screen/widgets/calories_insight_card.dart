import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../controller/home_screen_controller.dart';

class CaloriesInsightCard extends StatelessWidget {
  final HomeScreenController controller;
  
  const CaloriesInsightCard({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.blueGray900,
        borderRadius: BorderRadius.circular(12.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => Text(
            "${controller.caloriesConsumed.value} Calories",
            style: CustomTextStyles.headlineSmallSemiBold,
          )),
          SizedBox(height: 4.h),
          Obx(() => Text(
            "${controller.caloriesRemaining.value} Remaining",
            style: CustomTextStyles.titleSmallBluegray600,
          )),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "0",
                style: CustomTextStyles.labelMediumGray200,
              ),
              Obx(() => Text(
                "${controller.totalCalories.value}",
                style: CustomTextStyles.labelMediumGray200,
              )),
            ],
          ),
          SizedBox(height: 12.h),
          Obx(() => LinearProgressIndicator(
            value: controller.caloriesConsumed.value / controller.totalCalories.value,
            backgroundColor: appTheme.blueGray600,
            valueColor: AlwaysStoppedAnimation<Color>(appTheme.greenA70001),
          )),

        ],
      ),
    );
  }
}
