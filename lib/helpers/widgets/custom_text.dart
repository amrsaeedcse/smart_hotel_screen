import 'package:animation_task/helpers/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    required this.size,
    required this.fontWeight,
    this.color,
  });
  final double size;
  final String text;
  final FontWeight fontWeight;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.workSans(
        color: color ?? AppColors.textPrimary,
        fontSize: size,
        fontWeight: fontWeight,
      ),
    );
  }
}
