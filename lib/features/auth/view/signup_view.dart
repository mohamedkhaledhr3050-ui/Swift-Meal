import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:swift_meal/core/constants/app_colors.dart';
import 'package:swift_meal/features/auth/view/login_view.dart';
import 'package:swift_meal/features/auth/widgets/custom_btn.dart';
import 'package:swift_meal/shared/custom_text.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/custom_txtfield.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  late TextEditingController _emailController;
  late TextEditingController _nameController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _emailController = TextEditingController();
    _nameController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Gap(100.h),
                SvgPicture.asset(
                  AppAssets.logo,
                  colorFilter: ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                ),
                Gap(10.h),
                CustomText(text: "Welcome To Our Food App", color: AppColors.primary,),
                Gap(110.h),
                Expanded(
                  child: Container(
                    padding: REdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(30.r),
                        topLeft: Radius.circular(30.r),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Gap(30.h),
                          CustomTxtfield(
                            hint: AppStrings.name,
                            controller: _nameController,
                            validator: (value) =>
                                Validators.validateUsername(value),
                          ),
                          Gap(20.h),
                          CustomTxtfield(
                            hint: AppStrings.email,
                            controller: _emailController,
                            validator: (value) => Validators.validateEmail(value),
                          ),
                          Gap(20.h),
                          CustomTxtfield(
                            hint: AppStrings.password,
                            isPassword: true,
                            controller: _passwordController,
                            validator: (value) =>
                                Validators.validatePassword(value),
                          ),
                          Gap(20.h),
                          CustomTxtfield(
                            hint: AppStrings.confirmPassword,
                            isPassword: true,
                            controller: _confirmPasswordController,
                            validator: (value) =>
                                Validators.validateConfirmPassword(
                                  value,
                                  _passwordController.text,
                                ),
                          ),
                          Gap(35.h),
                          CustomBtn(
                            text: AppStrings.signup,
                            onTap: () {
                              if (_formKey.currentState!.validate()) {}
                            },
                            color: AppColors.primary,
                            textColor: Colors.white,
                          ),
                          Gap(20.h),
                          CustomBtn(
                            text: "Go To Login?",
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginView(),
                              ),
                            ),
                            color: Colors.white,
                            textColor: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
