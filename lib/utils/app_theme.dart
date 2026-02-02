import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_styles.dart';


class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.black,
      iconTheme: const IconThemeData(color: AppColors.yellow),
      titleTextStyle: AppStyles.regular16yellow,
      centerTitle: true
    ),
    scaffoldBackgroundColor: AppColors.black,
  );
    
}