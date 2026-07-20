import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:swift_meal/core/constants/app_colors.dart';

import '../../../shared/custom_text.dart';

class CardItem extends StatelessWidget {
  const CardItem({super.key, required this.image, required this.text, required this.desc, required this.rate});

  final String image, text, desc, rate;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: REdgeInsets.all(11),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Image.asset(
                  image,
                    fit: BoxFit.contain,
                  width: 120.w,
                  height: 120.h,
                ),
              ),
            ),
            Gap(9.h),
            CustomText(
              text: text,
              color: Color(0xff3C2F2F),
              size: 16.sp,
              weight: FontWeight.w600,
            ),
            CustomText(
              text: desc,
              color: Color(0xff3C2F2F),
              size: 16.sp,
              weight: FontWeight.w400,
            ),
            Gap(9.h),
            Row(
              children: [
                CustomText(
                  text: '⭐ $rate',
                ),
                Spacer(),
                Icon(CupertinoIcons.heart, color: AppColors.primary,),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
