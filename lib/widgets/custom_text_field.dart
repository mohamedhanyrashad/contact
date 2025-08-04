import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_styles.dart';
class CustomTextField extends StatelessWidget {
  TextEditingController controller;
  String hintText ;
  String? Function(String?) validator;

   CustomTextField({
     super.key ,
     required this.controller ,
     required this.hintText,
     required this.validator
   });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator ,
      controller: controller,
      cursorColor: AppColors.second,
      style: AppStyles.meduim10white,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppStyles.regular16hint,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.second)
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.second)
        ),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.red)
        ),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.red)
        ),
      ),
    );
  }
}
