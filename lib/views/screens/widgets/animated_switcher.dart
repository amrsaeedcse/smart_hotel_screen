import 'package:animation_task/controllers/view_control/view_cubit.dart';
import 'package:animation_task/helpers/theme/app_colors.dart';
import 'package:animation_task/helpers/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitcherAnimated extends StatefulWidget {
  const SwitcherAnimated({super.key});

  @override
  State<SwitcherAnimated> createState() => _SwitcherAnimatedState();
}

class _SwitcherAnimatedState extends State<SwitcherAnimated> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(100),
        color: AppColors.buttonBackGround,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    index = 0;
                    context.read<ViewCubit>().viewOffers();
                  });
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusGeometry.circular(100),
                    color: index == 0
                        ? AppColors.selectedButton
                        : AppColors.buttonBackGround,
                  ),
                  child: Center(
                    child: CustomText(
                      text: "Offers",
                      size: 18,
                      fontWeight: FontWeight.w500,
                      color: index == 0
                          ? AppColors.backGround
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    index = 1;
                    context.read<ViewCubit>().viewReviews();
                  });
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,

                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusGeometry.circular(100),
                    color: index == 1
                        ? AppColors.selectedButton
                        : AppColors.buttonBackGround,
                  ),
                  child: Center(
                    child: CustomText(
                      text: "Guest Reviews",
                      size: 18,
                      fontWeight: FontWeight.w500,
                      color: index == 1
                          ? AppColors.backGround
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
