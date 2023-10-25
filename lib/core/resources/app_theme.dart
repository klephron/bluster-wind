import 'package:flutter/material.dart';
import 'app_colors.dart';

ThemeData getTheme()=>
    ThemeData(
      primarySwatch: Colors.red,
      textTheme: const TextTheme(
        titleMedium: TextStyle(
          fontFamily: 'Evolvents',
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Evolvents',
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          fontFamily: 'Evolvents',
          fontSize: 11,
          fontWeight: FontWeight.w400,
          color: AppColors.grey,
        ),
        headlineSmall: TextStyle(
          fontFamily: 'Evolvents',
          fontSize: 11,
          fontWeight: FontWeight.w400,
          color: AppColors.grey,
        ),
      ),
    );
