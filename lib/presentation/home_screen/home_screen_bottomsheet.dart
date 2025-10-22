import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import 'controller/home_screen_controller.dart';
// ignore_for_file: must_be_immutable
class HomeScreenBottomsheet extends StatelessWidget {
  HomeScreenBottomsheet(this.controller, {Key? key}) : super(key: key);
  HomeScreenController controller;
  @override
  Widget build(BuildContext context) {
    return _buildDecemberEventRow();
  }
  /// Section Widget
  Widget _buildDecemberEventRow() {
    return Container(
      width: 392.h,
      padding: EdgeInsets.fromLTRB(16.h, 10.h, 24.h, 10.h),
      decoration: AppDecoration.outlineTeal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: Column(
                  spacing: 4,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "msg_december_22_25m".tr,
                      style: theme.textTheme.labelLarge,
                    ),
                    Text(
                      "lbl_upper_body".tr,
                      style: theme.textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
          CustomImageView(
            imagePath: ImageConstant.imgFrame,
            height: 24.h,
            width: 24.h,
          ),
        ],
      ),
    );
  }
}