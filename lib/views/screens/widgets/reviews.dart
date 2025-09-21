import 'package:animation_task/helpers/theme/app_colors.dart';
import 'package:animation_task/helpers/widgets/custom_star_row.dart';
import 'package:animation_task/helpers/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class Reviews extends StatelessWidget {
  const Reviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 136,
      padding: EdgeInsetsGeometry.all(16),
      decoration: BoxDecoration(
        color: AppColors.backGround,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: "john D.",
                    size: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  CustomStarRow(numberOfStars: 3, color: Color(0xff22C55E)),
                ],
              ),
              CustomText(
                text: "Amazing stay, highly recommend the spa!",
                size: 14,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: "Sarah K.",
                    size: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  CustomStarRow(numberOfStars: 4, color: Color(0xff22C55E)),
                ],
              ),
              CustomText(
                text: "Great service, room was very clean.",
                size: 14,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
