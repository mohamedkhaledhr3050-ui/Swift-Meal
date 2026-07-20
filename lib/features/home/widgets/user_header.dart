import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          spacing: 6.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(30.h),
            SvgPicture.asset(
              AppAssets.logo,
              height: 35.h,
              colorFilter: ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
            ),
            CustomText(
              text: "Hello, Mohamed Khalid",
              color: Color(0xff6A6A6A),
              size: 18.sp,
              weight: FontWeight.w500,
            ),
          ],
        ),
        Spacer(),
        CircleAvatar(
          radius: 33.r,
          backgroundColor: AppColors.primary,
          child: Icon(CupertinoIcons.person, color: Colors.white),
        ),
      ],
    );
  }
}
