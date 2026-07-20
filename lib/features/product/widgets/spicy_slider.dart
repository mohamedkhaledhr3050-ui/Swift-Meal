import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class SpicySlider extends StatelessWidget {
  const SpicySlider({super.key, required this.value, required this.onChanged});

  final double value;
  final void Function(double)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          "assets/details/details_img.png",
          height: 250.h,
        ),
        Spacer(),
        Column(
          children: [
            CustomText(
              text:
              "Customize Your Burger\nto Your Tastes. Ultimate\nExperience",
            ),
            Slider(
              min: 0,
              max: 1,
              value: value,
              onChanged: onChanged,
              inactiveColor: Colors.grey.shade300,
              activeColor: AppColors.primary,
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                CustomText(text: "🥶"),
                Gap(135.w),
                CustomText(text: "🌶️"),
              ],
            )
          ],
        ),
      ],
    );
  }
}
