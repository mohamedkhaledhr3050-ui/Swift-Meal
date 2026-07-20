import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:swift_meal/core/constants/app_assets.dart';
import 'package:swift_meal/core/constants/app_colors.dart';
import 'package:swift_meal/core/constants/app_strings.dart';
import 'package:swift_meal/core/utils/validators.dart';
import 'package:swift_meal/features/auth/view/signup_view.dart';
import 'package:swift_meal/features/auth/widgets/custom_btn.dart';
import 'package:swift_meal/root.dart';
import 'package:swift_meal/shared/custom_text.dart';
import 'package:swift_meal/shared/custom_txtfield.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
                Gap(200.h),
                SvgPicture.asset(
                  AppAssets.logo,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                Gap(10),
                CustomText(
                  text: AppStrings.welcome,
                  color: AppColors.primary,
                  weight: FontWeight.w600,
                  size: 17.sp,
                ),
                Gap(70.h),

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
                            hint: AppStrings.email,
                            controller: _emailController,
                            validator: (value) =>
                                Validators.validateEmail(value),
                          ),
                          Gap(20.h),
                          CustomTxtfield(
                            hint: AppStrings.password,
                            controller: _passwordController,
                            isPassword: true,
                            validator: (value) =>
                                Validators.validatePassword(value),
                          ),
                          Gap(30),
                          CustomBtn(
                            text: AppStrings.login,
                            onTap: () {
                              if (_formKey.currentState!.validate()) {}
                            },
                            color: AppColors.primary,
                            textColor: Colors.white,
                          ),
                          Gap(20.h),
                          CustomBtn(
                            text: "Create Account?",
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignupView(),
                              ),
                            ),
                          ),
                          Gap(10.h),
                          TextButton(onPressed: (){
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) => Root(),
                            ));
                          }, child: CustomText(text: "Continue as a guest ?", color: Colors.white70,))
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
