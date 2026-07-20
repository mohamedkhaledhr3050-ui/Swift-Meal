import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      shadowColor: Colors.grey,
      elevation: 5,
      borderRadius: BorderRadius.circular(20.r),
      child: TextField(
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          prefixIcon: Icon(
            CupertinoIcons.search,
            color: Color(0xff3C2F2F),
          ),
          hintText: "Search",
          hintStyle: TextStyle(
            color: Color(0xff3C2F2F),
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.r),
            borderSide: BorderSide(color: Colors.white70),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.r),
            borderSide: BorderSide(color: Colors.white70),
          ),
        ),
      ),
    );
  }
}
