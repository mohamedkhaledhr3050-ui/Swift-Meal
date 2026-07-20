import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swift_meal/features/cart/widgets/cart_item.dart';
import 'package:swift_meal/features/checkout/views/checkout_view.dart';

import '../../../shared/custom_button.dart';
import '../../../shared/custom_text.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final int itemCount = 4;
  late List<int> quantities = [];

  @override
  void initState() {
    quantities = List.generate(itemCount, (index) => 1);
    super.initState();
  }

  void onAdd(int index) {
    setState(() {
      quantities[index]++;
    });
  }

  void onMinus(int index) {
    setState(() {
      if (quantities[index] > 1) {
        quantities[index]--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: REdgeInsets.only(top: 30, right: 13, left: 13, bottom: 150),
        child: ListView.builder(
          itemCount: itemCount,
          itemBuilder: (context, index) {
            return CartItem(
              key: ValueKey(index),
              image: "assets/test/cart_img.png",
              text: "Hamburger",
              desc: "Veggie Burger",
              number: quantities[index],
              onAdd: () => onAdd(index),
              onMinus: () => onMinus(index),
            );
          },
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
                  CustomText(text: "Total", size: 18.sp, weight: FontWeight.w600),
                  CustomText(
                    text: "\$ 99.19",
                    size: 30.sp,
                    weight: FontWeight.w600,
                  ),
                ],
              ),
              const Spacer(),
              CustomButton(
                title: "Checkout",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CheckoutView()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
