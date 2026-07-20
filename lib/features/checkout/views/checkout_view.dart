import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:swift_meal/features/checkout/widgets/order_details_widget.dart';
import 'package:swift_meal/features/checkout/widgets/success_dialog.dart';
import 'package:swift_meal/shared/custom_text.dart';

import '../../../shared/custom_button.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String selectedValue = "Cash";
  bool isSelected = false;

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
        padding: REdgeInsets.all(19),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Order summary",
                weight: FontWeight.bold,
                size: 20,
              ),
              Gap(20.h),
              OrderDetailsWidget(
                order: "\$16.48",
                taxes: "\$0.3",
                fees: "\$1.5",
                total: "\$18.19",
              ),
              Gap(67.h),
              CustomText(
                text: "Payment methods",
                size: 20.sp,
                weight: FontWeight.w600,
              ),
              Gap(22.h),
              ListTile(
                onTap: () => setState(() => selectedValue = "Cash"),
                contentPadding: REdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20.r),
                ),
                tileColor: Color(0xff3C2F2F),
                leading: Image.asset(
                  "assets/icon/cash.png",
                  width: 72.w,
                  height: 72.h,
                ),
                title: CustomText(
                  text: "Cash on Delivery",
                  color: Colors.white,
                  size: 20.sp,
                  weight: FontWeight.w500,
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: "Cash",
                  groupValue: selectedValue,
                  onChanged: (value) {
                    setState(() => selectedValue = value!);
                  },
                ),
              ),
              Gap(20),
              ListTile(
                onTap: () => setState(() => selectedValue = "Visa"),
                contentPadding: REdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 3,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20.r),
                ),
                tileColor: Colors.blue.shade900,
                leading: Image.asset(
                  "assets/icon/visa.png",
                  color: Colors.white,
                  width: 72.w,
                  height: 72.h,
                ),
                title: CustomText(
                  text: "Dept Card",
                  color: Colors.white,
                  size: 20.sp,
                  weight: FontWeight.w500,
                ),
                subtitle: CustomText(
                  text: "3566 **** **** 0505",
                  color: Colors.grey,
                  size: 15.sp,
                  weight: FontWeight.w500,
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: "Visa",
                  groupValue: selectedValue,
                  onChanged: (value) {
                    setState(() => selectedValue = value!);
                  },
                ),
              ),
              Gap(10.h),
              Row(
                children: [
                  Checkbox(
                    value: isSelected,
                    onChanged: (v) => setState(() => isSelected = v!),
                    activeColor: Color(0xffEF2A39),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                  CustomText(
                    text: "Save card details for future payments",
                    color: Color(0xff808080),
                    size: 16.sp,
                    weight: FontWeight.w400,
                  ),
                ],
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "Total Price",
                    size: 18.sp,
                    weight: FontWeight.w600,
                  ),
                  CustomText(
                    text: "\$ 18.19",
                    size: 30.sp,
                    weight: FontWeight.w600,
                  ),
                ],
              ),
              Spacer(),
              CustomButton(
                title: "Pay Now",
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        backgroundColor: Colors.transparent,
                        child: SuccessDialog(),
                      );
                    },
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
