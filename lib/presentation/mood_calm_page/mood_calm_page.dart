import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../theme/custom_button_style.dart';
import '../../widgets/custom_elevated_button.dart';
import 'controller/mood_calm_controller.dart';
import 'models/mood_calm_model.dart';
import 'widgets/mood_wheel_widget.dart';

// ignore_for_file: must_be_immutable
class MoodCalmPage extends StatelessWidget {
  MoodCalmPage({Key? key}) : super(key: key);
  final MoodCalmController controller =
  Get.put(MoodCalmController(MoodCalmModel().obs));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.black900,
      body: SafeArea(
        child: Container(
          height: 836.h,
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 22.h),
          child: Stack(
            alignment: Alignment.center,
            children: [
              /// 🌈 Top soft light gradient effect
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 180.h,
                child: Container(
                  width: 300    ,
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.topCenter,
                      radius: 1.0,
                      colors: [
                        Colors.white.withOpacity(0.35),

                        Colors.blue.withOpacity(0.15),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.4, 1.0],
                    ),
                  ),
                ),
              ),

              /// 🌙 Main Content
              SizedBox(
                width: double.maxFinite,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Time already shown by iOS bar, so we just keep space
                    SizedBox(height: 16.h),

                    // Title Section
                    Text(
                      "Mood",
                      style: theme.textTheme.headlineLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 22.h),
                    Padding(
                      padding: EdgeInsets.only(left: 16.h),
                      child: Text(
                        "Start your day",
                        style: CustomTextStyles.bodyLargeGray200,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      width: 298.h,
                      margin: EdgeInsets.only(left: 16.h),
                      child: Text(
                        "How are you feeling at the Moment?",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: CustomTextStyles.headlineSmallSemiBold.copyWith(
                          height: 1.20,
                        ),
                      ),
                    ),
                    SizedBox(height: 36.h),

                    // Mood Wheel
                    Center(
                      child: MoodWheelWidget(controller: controller),
                    ),
                    SizedBox(height: 24.h),

                    // Current Mood
                    Align(
                      alignment: Alignment.center,
                      child: Obx(
                            () => Text(
                          controller.currentMood.value,
                          style: theme.textTheme.headlineMedium,
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Continue Button
                    CustomElevatedButton(
                      height: 48.h,
                      text: "Continue",
                      buttonStyle: CustomButtonStyles.fillPrimary,
                      buttonTextStyle:
                      CustomTextStyles.titleMediumManropeBlack900,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
