import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../models/app_navigation_model.dart';
class AppNavigationController extends GetxController {
  Rx<AppNavigationModel> appNavigationModelObj = AppNavigationModel().obs;
}