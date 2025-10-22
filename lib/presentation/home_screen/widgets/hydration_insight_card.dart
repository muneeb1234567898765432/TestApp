import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../controller/home_screen_controller.dart';

class HydrationInsightCard extends StatelessWidget {
  final HomeScreenController controller;

  const HydrationInsightCard({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: appTheme.blueGray900,
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                // Left side - Hydration percentage and title
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() => Text(
                        "${controller.hydrationPercentage.value}%",
                        style: TextStyle(
                          fontSize: 32.fSize,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF66B2FF), // Light blue color
                        ),
                      )),
                      SizedBox(height: 8.h),
                      Text(
                        "Hydration",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.fSize,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Builder(
                        builder: (context) => GestureDetector(
                          onTap: () => _showHydrationLogDialog(context),
                          child: Text(
                            "Log Now",
                            style: TextStyle(
                              color: Color(0xFFAAAAAA), // Light gray
                              fontSize: 14.fSize,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Right side - Hydration scale
                _buildHydrationScale(),
              ],
            ),
          ),

          SizedBox(height: 10.h,),

          Container(
            // margin: EdgeInsets.only(top: 16.h),
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.h),
            decoration: BoxDecoration(
              color: Color(0xFF2F4F4F), // Dark teal background
              borderRadius: BorderRadius.circular(8.h),
            ),
            child: Text(
              "500 ml added to water log",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.fSize,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Hydration Scale Widget
  /// Hydration Scale Widget (Styled like the image)
  Widget _buildHydrationScale() {
    return Container(
      width: 200,
      height: 100,
      // color: const Color(0xFF1C1C1E), // Dark background
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // Dashed vertical scale line
          Positioned(
            left: 35,
            top: 10,
            bottom: 10,
            child: LayoutBuilder(
              builder: (context, constraints) {
                int dashCount = 12;
                double dashHeight = constraints.maxHeight / (dashCount * 2);
                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(dashCount, (index) {
                    return Container(
                      width: 3,
                      height: dashHeight,
                      decoration: BoxDecoration(
                        color: index.isEven
                            ? Colors.blueAccent.withOpacity(0.6)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  }),
                );
              },
            ),
          ),

          // Markers and labels (0L, 2L)
          Positioned(
            left: 10,
            top: 0,
            bottom: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top (2L)
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.lightBlueAccent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      "2 L",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
                // Middle (1L)
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.lightBlueAccent.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      "1 L",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
                // Bottom (0L)
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.lightBlueAccent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      "0 L",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Horizontal line (bottom)
          Positioned(
            bottom: 5,
            left: 35,
            right: 35,
            child: Container(
              height: 1,
              color: Colors.grey.withOpacity(0.4),
            ),
          ),

          // Current value text (bottom-right)
          const Positioned(
            bottom: 0,
            right: 0,
            child: Text(
              "0ml",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }


  /// Show Hydration Log Dialog
  void _showHydrationLogDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: appTheme.blueGray900,
        title: Text(
          "Log Hydration",
          style: CustomTextStyles.titleLargeGray200,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "How much water did you drink?",
              style: CustomTextStyles.bodyMediumGray200,
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildHydrationButton(context, "250ml", 250),
                _buildHydrationButton(context, "500ml", 500),
                _buildHydrationButton(context, "750ml", 750),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel", style: TextStyle(color: appTheme.gray200)),
          ),
        ],
      ),
    );
  }

  /// Hydration Button Widget
  Widget _buildHydrationButton(BuildContext context, String label, int amount) {
    return GestureDetector(
      onTap: () {
        controller.updateHydration(amount);
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.h),
        decoration: BoxDecoration(
          color: appTheme.greenA70001,
          borderRadius: BorderRadius.circular(8.h),
        ),
        child: Text(
          label,
          style: TextStyle(color: Colors.white, fontSize: 12.fSize),
        ),
      ),
    );
  }
}


