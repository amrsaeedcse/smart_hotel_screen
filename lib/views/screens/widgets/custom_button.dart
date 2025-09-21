import 'package:flutter/material.dart';

import '../../../helpers/theme/app_colors.dart';
import '../../../helpers/widgets/custom_text.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({super.key});

  @override
  _CustomButtonState createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> clickAnim;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    clickAnim = Tween(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.linear),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(scale: clickAnim.value, child: child);
      },
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.selectedButton,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () async {
          await _animationController.forward();
          await _animationController.reverse();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              text: "Book Now",
              size: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.backGround,
            ),
          ],
        ),
      ),
    );
  }
}
