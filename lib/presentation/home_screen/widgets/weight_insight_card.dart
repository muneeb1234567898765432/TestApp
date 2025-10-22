import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../controller/home_screen_controller.dart';

class WeightInsightCard extends StatelessWidget {
  final HomeScreenController controller;
  
  const WeightInsightCard({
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
            "${controller.currentWeight.value.toInt()} kg",
            style: CustomTextStyles.headlineSmallSemiBold,
          )),
          SizedBox(height: 4.h),
          Obx(() => Row(
            children: [
              Icon(
                Icons.trending_up,
                color: controller.weightChange.value >= 0 ? appTheme.greenA70001 : appTheme.pink200,
                size: 16.h,
              ),
              SizedBox(width: 4.h),
              Text(
                "${controller.weightChange.value >= 0 ? '+' : ''}${controller.weightChange.value.toStringAsFixed(1)}kg",
                style: CustomTextStyles.bodyMediumGray200.copyWith(
                  color: controller.weightChange.value >= 0 ? appTheme.greenA70001 : appTheme.pink200,
                ),
              ),
            ],
          )),
          SizedBox(height: 8.h),
          Text(
            "Weight",
            style: CustomTextStyles.titleSmallBluegray600.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
