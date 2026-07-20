import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:swift_meal/core/constants/app_colors.dart';
import 'package:swift_meal/shared/custom_button.dart';
import 'package:swift_meal/shared/custom_text.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(30),
      height: 430.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade700,
            blurRadius: 10,
            offset: Offset(0, 0),
          ),
        ],
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.primary,
            child: Icon(
              CupertinoIcons.check_mark,
              color: Colors.white,
              size: 30,
            ),
          ),
          Gap(20.h),
          CustomText(
            text: "Success",
            size: 30.sp,
            weight: FontWeight.w700,
            color: AppColors.primary,
          ),
          Gap(6.h),
          CustomText(
            text:
                "Your payment was successful.\nA receipt for this purchase has\nbeen sent to your email.",
            size: 16.sp,
            weight: FontWeight.w400,
            color: Colors.grey.shade700,
          ),
          Gap(50.h),
          CustomButton(title: "Go Back", onTap: ()=> Navigator.pop(context)),
        ],
      ),
    );
  }
}
