import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../controller/home_screen_controller.dart';
import 'calories_insight_card.dart';
import 'weight_insight_card.dart';
import 'hydration_insight_card.dart';

class MyInsightsSection extends StatelessWidget {
  final HomeScreenController controller;
  
  const MyInsightsSection({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "My Insights",
            style: CustomTextStyles.headlineSmallSemiBold,
          ),
          SizedBox(height: 16.h),
          Column(
            children: [
              Row(
                children: [
                  Expanded(child: CaloriesInsightCard(controller: controller)),
                  SizedBox(width: 12.h),
                  Expanded(child: WeightInsightCard(controller: controller)),

                ],
              ),
              SizedBox(height: 12.h,),
              Row(
                children: [
                  Expanded(child: HydrationInsightCard(controller: controller)),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
