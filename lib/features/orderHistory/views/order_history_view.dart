import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swift_meal/shared/custom_button.dart';

import '../../../shared/custom_text.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: REdgeInsets.all(13),
        child: ListView.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white,
              child: Padding(
                padding: REdgeInsets.symmetric(horizontal: 25, vertical: 10),
                child: Column(
                  spacing: 20,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          "assets/test/cart_img.png",
                          width: 90.w,
                          height: 102.h,
                          fit: BoxFit.cover,
                        ),

                        Flexible(
                          child: Column(
                            children: [
                              CustomText(
                                text: "Hamburger",
                                weight: FontWeight.w600,
                                size: 16.sp,
                              ),
                              CustomText(
                                text: "Quantity: x3",
                                weight: FontWeight.w400,
                                size: 16.sp,
                              ),
                              CustomText(
                                text: "Price: 20\$",
                                weight: FontWeight.w400,
                                size: 16.sp,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    CustomButton(
                      title: "Order Again",
                      width: double.infinity,
                      onTap: () {},
                      color: Colors.grey.shade700,
                      height: 55.h,
                      padding: REdgeInsets.symmetric(vertical: 15),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
