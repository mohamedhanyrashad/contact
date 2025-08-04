import 'dart:ui';
import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles{
  static const TextStyle meduim20second = TextStyle(
    color: AppColors.second,
    fontSize: 20,
    fontWeight: FontWeight.w500
  );
  static const TextStyle meduim16second = TextStyle(
      color: AppColors.second,
      fontSize: 16,
      fontWeight: FontWeight.w500
  );
  static const TextStyle meduim10white = TextStyle(
      color: AppColors.white,
      fontSize: 16,
      fontWeight: FontWeight.w500
  );
  static const TextStyle meduim14primary = TextStyle(
      color: AppColors.primary,
      fontSize: 14,
      fontWeight: FontWeight.w500
  );
  static const TextStyle meduim10primary = TextStyle(
      color: AppColors.primary,
      fontSize: 10,
      fontWeight: FontWeight.w500
  );
  static const TextStyle regular16hint = TextStyle(
      color: AppColors.hint,
      fontSize: 16,
      fontWeight: FontWeight.w400
  );
  static const TextStyle regular20primary = TextStyle(
      color: AppColors.primary,
      fontSize: 20,
      fontWeight: FontWeight.w400
  );
}