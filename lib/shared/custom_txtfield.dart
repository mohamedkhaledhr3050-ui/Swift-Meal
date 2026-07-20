import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:swift_meal/core/constants/app_colors.dart';

class CustomTxtfield extends StatefulWidget {
  const CustomTxtfield({
    super.key,
    required this.hint,
    this.isPassword = false,
    required this.controller,
    required this.validator
  });

  final String hint;
  final bool isPassword;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  State<CustomTxtfield> createState() => _CustomTxtfieldState();
}

class _CustomTxtfieldState extends State<CustomTxtfield> {
  late bool _obscureText;

  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
  }

  void _togglePassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: _obscureText,
      cursorColor: AppColors.primary,
      decoration: InputDecoration(
        suffixIcon: widget.isPassword
            ? GestureDetector(
                onTap: _togglePassword,
                child: _obscureText
                    ? Icon(CupertinoIcons.eye, color: AppColors.primary)
                    : Icon(CupertinoIcons.eye_slash, color: AppColors.primary),
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary),
        ),
        hintText: widget.hint,
        hintStyle: TextStyle(
          color: AppColors.primary,
        ),
        fillColor: Colors.white,
        filled: true,
      ),
    );
  }
}
