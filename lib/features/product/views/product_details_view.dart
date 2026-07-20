import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:swift_meal/features/product/widgets/spicy_slider.dart';
import 'package:swift_meal/features/product/widgets/topping_card.dart';
import 'package:swift_meal/shared/custom_button.dart';
import 'package:swift_meal/shared/custom_text.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  double selectedValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: REdgeInsets.all(18),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpicySlider(
                onChanged: (v)=> setState(() => selectedValue = v),
                value: selectedValue,
              ),
              Gap(52.h),
              CustomText(text: "Toppings", size: 18.sp, weight: FontWeight.w600,),
              Gap(9.h),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 15,
                  children: List.generate(4, (index) => ToppingCard(imageUrl: "assets/test/onion.png", label: "Onion", onAdd: (){}),),
                ),
              ),
              Gap(52.h),
              CustomText(text: "Side Options", size: 18.sp, weight: FontWeight.w600,),
              Gap(9.h),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 15,
                  children: List.generate(4, (index) => ToppingCard(imageUrl: "assets/test/onion.png", label: "Onion", onAdd: (){}),),
                ),
              ),
              Gap(150.h),


            ],
          ),
        ),
      ),
      bottomSheet: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade700,
              blurRadius: 10,
              offset: Offset(0, 0),
            ),
          ],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
        ),
        height: 123.h,
        child: Padding(
          padding: REdgeInsets.all(20),
          child: Row(
            children: [
              Column(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: "Total", size: 18.sp, weight: FontWeight.w600,),
                  CustomText(text: "\$ 18.19", size: 30.sp, weight: FontWeight.w600,),

                ],
              ),
              Spacer(),
              CustomButton(title: "Add To Cart", onTap: (){}),
            ],
          ),
        ),
      ),
    );
  }
}
