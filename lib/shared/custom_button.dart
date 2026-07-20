import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/constants/app_colors.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    this.width,
    this.padding,
    this.color,
    this.height,
  });

  final String title;
  final void Function()? onTap;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height ?? 70.h,
        padding: padding ?? REdgeInsets.symmetric(horizontal: 45, vertical: 23),
        decoration: BoxDecoration(
          color: color ?? AppColors.primary,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Center(
          child: CustomText(
            text: title,
            color: Colors.white,
            weight: FontWeight.w600,
            size: 18.sp,
          ),
        ),
      ),
    );
  }
}
