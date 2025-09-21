import 'package:animation_task/helpers/theme/app_colors.dart';
import 'package:animation_task/helpers/widgets/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PriceRange extends StatefulWidget {
  const PriceRange({super.key});

  @override
  State<PriceRange> createState() => _PriceRangeState();
}

class _PriceRangeState extends State<PriceRange> {
  double width = 0;
  TextEditingController textEditingController = TextEditingController(
    text: "1",
  );

  @override
  void initState() {
    // TODO: implement initState
    textEditingController.addListener(() {
      print("dewewe");
      double value = double.tryParse(textEditingController.text) ?? 1;

      // نخليها في الرينج 1 → 10000
      value = value.clamp(1, 10000);

      // أكبر عرض تحبه (ممكن تخليه ثابت أو تحسبه من MediaQuery)
      double maxWidth = MediaQuery.of(context).size.width - 24;

      // نحسب العرض بنسبة وتناسب
      setState(() {
        width = ((value - 1) / (10000 - 1)) * maxWidth;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: "Price Range:", size: 18, fontWeight: FontWeight.w500),
        SizedBox(height: 8),
        SizedBox(
          height: 40,
          child: TextField(
            controller: textEditingController,
            style: GoogleFonts.workSans(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            expands: true,
            maxLines: null,
            decoration: InputDecoration(
              contentPadding: EdgeInsetsGeometry.symmetric(
                vertical: 0,
                horizontal: 0,
              ),
              prefixIcon: Container(
                alignment: Alignment.centerRight,
                padding: EdgeInsets.only(right: 7),
                child: Icon(
                  Icons.attach_money_rounded,
                  color: AppColors.textSecondary,
                  size: 25,
                ),
              ),
              suffixIcon: Container(
                padding: EdgeInsets.only(right: 12),
                child: Icon(
                  Icons.trending_up_outlined,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
              ),
              prefixIconConstraints: BoxConstraints.expand(
                width: 40,
                height: 40,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: AppColors.textSecondary,
                  width: 1.1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: AppColors.textSecondary,
                  width: 1.1,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: AppColors.textSecondary,
                  width: 1.1,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: AppColors.textSecondary,
                  width: 1.1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: AppColors.textSecondary,
                  width: 1.1,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 12),
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.buttonBackGround,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            AnimatedContainer(
              duration: Duration(milliseconds: 1000),
              curve: Curves.easeInOut,
              width: width,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.selectedButton,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ],
        ),
        SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: "\$1",
              size: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
            CustomText(
              text: "\$10K",
              size: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ],
    );
  }
}
