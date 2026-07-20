
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? weight;
  final double? size;
  final int? maxLines;

  const CustomText({
    super.key,
    required this.text,
    this.color,
    this.weight,
    this.size,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color,
        overflow: TextOverflow.ellipsis,
      ),
      maxLines: maxLines,
      textScaler: TextScaler.linear(1.0),
    );
  }
}
