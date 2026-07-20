import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swift_meal/shared/custom_text.dart';

class ToppingCard extends StatelessWidget {
  final String imageUrl;
  final String label;
  final VoidCallback onAdd;

  const ToppingCard({
    super.key,
    required this.imageUrl,
    required this.label,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: Container(
        width: 125.w,
        color: const Color(0xFF3A3A3A),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30.r), bottomRight: Radius.circular(30.r)),
                color: Colors.white,
              ),
              height: 130.h,
              width: double.infinity,

              padding: REdgeInsets.all(16),
              child: Image.asset(imageUrl, fit: BoxFit.cover),
            ),
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: label,
                    size: 18.sp,
                    weight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  GestureDetector(
                    onTap: onAdd,
                    child: Container(
                      padding: REdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
