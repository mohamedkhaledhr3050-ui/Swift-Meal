import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../shared/custom_text.dart';

class CheckoutText extends StatelessWidget {
  const CheckoutText({
    super.key,
    this.weight,
    this.color,
    required this.text,
    required this.value,
    this.size,
  });

  final String text, value;
  final FontWeight? weight;
  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: text,
          weight:weight?? FontWeight.w400,
          size: size?? 18.sp,
          color:color?? Color(0xff7D7D7D),
        ),

        CustomText(
          text: value,
          weight:weight?? FontWeight.w400,
          size: size?? 18.sp,
          color:color?? Color(0xff7D7D7D),
        ),
      ],
    );
  }
}
