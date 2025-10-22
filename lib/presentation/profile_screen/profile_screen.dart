import 'package:flutter/material.dart';
import '../../core/app_export.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.black900,
      body: Center(
        child: Text(
          "Profile Screen",
          style: CustomTextStyles.headlineSmallSemiBold.copyWith(
            color: appTheme.gray200,
          ),
        ),
      ),
    );
  }
}
