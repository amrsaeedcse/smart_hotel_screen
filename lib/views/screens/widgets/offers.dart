import 'package:animation_task/helpers/widgets/custom_text.dart';
import 'package:flutter/material.dart';

import '../../../helpers/theme/app_colors.dart';

class Offers extends StatelessWidget {
  const Offers({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Container(
              height: 178,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(24),
                image: DecorationImage(
                  image: AssetImage("assets/images/offer.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              left: 12,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(
                    text: "20% off this weekend!",
                    size: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.backGround,
                  ),
                  CustomText(
                    text: "Book now and save big on your stay.",
                    size: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.backGround,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
