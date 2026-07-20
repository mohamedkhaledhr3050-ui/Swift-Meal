import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    this.onAdd,
    this.onMinus,
    this.onRemove,
    required this.number,
  });

  final String image, text, desc;
  final Function()? onAdd;
  final Function()? onMinus;
  final Function()? onRemove;
  final int number;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 3,
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 25, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  image,
                  width: 90.w,
                  height: 102.h,
                  fit: BoxFit.cover,
                ),
                CustomText(text: text, weight: FontWeight.w600, size: 16.sp),
                CustomText(text: desc, weight: FontWeight.w400, size: 16.sp),
              ],
            ),

            Column(
              children: [
                Row(
                  spacing: 20,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.primary,
                      child: IconButton(
                        onPressed: onAdd,
                        icon: Icon(
                          CupertinoIcons.add,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                    CustomText(
                      text: number.toString(),
                      weight: FontWeight.bold,
                      size: 20.sp,
                    ),
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.primary,
                      child: IconButton(
                        onPressed: onMinus,
                        icon: Icon(
                          CupertinoIcons.minus,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(41.h),
                GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    padding: REdgeInsets.symmetric(
                      horizontal: 36,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      color: AppColors.primary,
                    ),
                    child: CustomText(
                      text: "Remove",
                      color: Colors.white,
                      size: 18.sp,
                      weight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
