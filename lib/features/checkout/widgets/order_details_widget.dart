import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'checkout_text.dart';

class OrderDetailsWidget extends StatelessWidget {
  const OrderDetailsWidget({super.key, required this.order, required this.taxes, required this.fees, required this.total});

  final String order,taxes, fees, total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckoutText(text: "Order", value: order),
        Gap(16.h),
        CheckoutText(text: "Taxes", value: taxes),
        Gap(16.h),
        CheckoutText(text: "Delivery fees", value: fees),
        Gap(14.h),
        Divider(),
        Gap(24.h),
        CheckoutText(
          text: "Total",
          value: total,
          weight: FontWeight.w600,
          color: Colors.black,
        ),
        Gap(26.h),
        CheckoutText(
          text: "Estimated delivery time:",
          value: "15 - 30 mins",
          weight: FontWeight.w600,
          size: 14.sp,
          color: Colors.black,
        ),
      ],
    );
  }
}
