import 'package:flutter/material.dart';
import 'app_colors.dart';

ThemeData getTheme()=>
    ThemeData(
      primarySwatch: Colors.red,
      textTheme: const TextTheme(
        titleMedium: TextStyle(
          fontFamily: 'Evolventa',
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Evolventa',
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Evolventa',
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          fontFamily: 'Evolventa',
          fontSize: 11,
          fontWeight: FontWeight.w400,
          color: AppColors.grey,
        ),
        headlineSmall: TextStyle(
          fontFamily: 'Evolventa',
          fontSize: 11,
          fontWeight: FontWeight.w400,
          color: AppColors.grey,
        ),
      ),
    );
