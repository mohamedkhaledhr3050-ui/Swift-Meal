import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:swift_meal/core/constants/app_colors.dart';
import 'package:swift_meal/features/auth/widgets/custom_profile_txtfield.dart';
import 'package:swift_meal/shared/custom_button.dart';

import '../../../shared/custom_text.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    _nameController.text = "Knuckles";
    _emailController.text = "Knuckles@gmail.com";
    _addressController.text = "55Dubai, UAE";
    super.initState();
  }


  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back, color: Colors.white,),
          ),
          actions: [
            IconButton(onPressed: (){}, icon: SvgPicture.asset("assets/icon/settings.svg"))
          ],
        ),
        body: Padding(
          padding: REdgeInsets.all(17),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: Container(
                    height: 129.h,
                    width: 126.w ,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: Colors.white,
                        width: 3
                      ),
                      color: Colors.grey
                    ),
                    child: Icon(CupertinoIcons.person, size: 70,),
                  ),
                ),
                Gap(39.h),
                CustomProfileTxtfield(controller: _nameController, label: "Name"),
                Gap(25.h),
                CustomProfileTxtfield(controller: _emailController, label: "Email"),
                Gap(25.h),
                CustomProfileTxtfield(controller: _addressController, label: "Delivery address"),
                Gap(36.h),
                Divider(),
                Gap(36.h),
                ListTile(
                  contentPadding: REdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 3,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(20.r),
                  ),
                  tileColor: Color(0xffF3F4F6),
                  leading: Image.asset(
                    "assets/icon/profile_visa.png",
                    width: 72.w,
                    height: 72.h,
                  ),
                  title: CustomText(
                    text: "Dept Card",
                    size: 14.sp,
                    weight: FontWeight.w500,
                  ),
                  subtitle: CustomText(
                    text: "3566 **** **** 0505",
                    color: Colors.grey,
                    size: 15.sp,
                    weight: FontWeight.w500,
                  ),
                  trailing: CustomText(text: "Default"),
                ),
                Gap(150.h),
            
              ],
            ),
          ),
        ),
        bottomSheet: Container(
          height: 80.h,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade800,
                blurRadius: 20.r
              )
            ]
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                padding: REdgeInsets.symmetric(horizontal: 30, vertical: 15),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12.r)
                ),
                child: Row(
                  spacing: 10,
                  children: [
                    CustomText(text: "Edit Profile", weight: FontWeight.w500, color: Colors.white,),
                    Icon(CupertinoIcons.pencil,color: Colors.white,)
                  ],
                ),
              ),
              Container(
                padding: REdgeInsets.symmetric(horizontal: 30, vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: AppColors.primary
                  ),
                  borderRadius: BorderRadius.circular(12.r)
                ),
                child: Row(
                  spacing: 10,
                  children: [
                    CustomText(text: "Log out", weight: FontWeight.w500, color: AppColors.primary,),
                    Icon(Icons.logout,color: AppColors.primary,)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
