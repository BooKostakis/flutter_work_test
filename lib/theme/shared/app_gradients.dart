import 'package:flutter/material.dart';
import 'package:flutter_work_test/theme/shared/app_colors.dart';

class AppGradients {
  static const LinearGradient mainGradient = LinearGradient(
    colors: <Color>[AppColors.secondaryDarkBlue, AppColors.primaryDarkBlue],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
