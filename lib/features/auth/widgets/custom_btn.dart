import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({super.key, required this.text, required this.onTap , this.color , this.textColor});

  final void Function()? onTap;
  final String text;
  final Color? color;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color:color?? Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: Colors.white
          )
        ),
        width: double.infinity,
        height: 70.h,
        child: Center(
          child: CustomText(
            text: text,
            color:textColor?? AppColors.primary,
            size: 20.sp,
            weight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
