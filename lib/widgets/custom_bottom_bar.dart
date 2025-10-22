import 'package:flutter/material.dart';
import '../core/app_export.dart';
enum BottomBarEnum { Nutrition, Plan, Mood, Profile }
// ignore_for_file: must_be_immutable
class CustomBottomBar extends StatelessWidget {
  CustomBottomBar({Key? key, this.onChanged, this.selectedIndex}) : super(key: key);
  RxInt? selectedIndex;
  List<BottomMenuModel> bottomMenuList = [
    BottomMenuModel(
      icon: ImageConstant.imgFrameBlueGray40001,
      activeIcon: ImageConstant.imgFrameBlueGray40001,
      title: "lbl_nutrition".tr,
      type: BottomBarEnum.Nutrition,
    ),
    BottomMenuModel(
      icon: ImageConstant.imgNavPlan,
      activeIcon: ImageConstant.imgNavPlan,
      title: "lbl_plan".tr,
      type: BottomBarEnum.Plan,
    ),
    BottomMenuModel(
      icon: ImageConstant.imgNavMood,
      activeIcon: ImageConstant.imgNavMood,
      title: "lbl_mood".tr,
      type: BottomBarEnum.Mood,
    ),
    BottomMenuModel(
      icon: ImageConstant.imgNavProfile,
      activeIcon: ImageConstant.imgNavProfile,
      title: "lbl_profile".tr,
      type: BottomBarEnum.Profile,
    ),
  ];
  Function(BottomBarEnum)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Divider(height: 1.h, thickness: 1.h, color: appTheme.blueGray900),
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
            border: Border(
              top: BorderSide(color: appTheme.gray80001, width: 0.5.h),
            ),
          ),
          child: Obx(
            () => BottomNavigationBar(
              backgroundColor: Colors.transparent,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              selectedFontSize: 0,
              elevation: 0,
              currentIndex: selectedIndex?.value ?? 0,
              type: BottomNavigationBarType.fixed,
              items: List.generate(bottomMenuList.length, (index) {
                return BottomNavigationBarItem(
                  icon: Column(
                    spacing: 2,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomImageView(
                        imagePath: bottomMenuList[index].icon,
                        height: 22.h,
                        width: 22.h,
                        color: Colors.grey,
                      ),
                      Text(
                        bottomMenuList[index].title ?? "",
                        style: CustomTextStyles.bodyMediumGray200.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  activeIcon: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomImageView(
                        imagePath: bottomMenuList[index].activeIcon,
                        height: 22.h,
                        width: 22.h,
                        color: Colors.white,
                      ),
                      SizedBox(height: 6.6099854.h),
                      Text(
                        bottomMenuList[index].title ?? "",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.fSize,
                          fontFamily: 'Mulish',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  label: '',
                );
              }),
              onTap: (index) {
                onChanged?.call(bottomMenuList[index].type);
              },
            ),
          ),
        ),
      ],
    );
  }
}
class BottomMenuModel {
  BottomMenuModel({
    required this.icon,
    required this.activeIcon,
    this.title,
    required this.type,
  });
  String icon;
  String activeIcon;
  String? title;
  BottomBarEnum type;
}
class DefaultWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffffffff),
      padding: EdgeInsets.all(10),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Please replace the respective Widget here',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}