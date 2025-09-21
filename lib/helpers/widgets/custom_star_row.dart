import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomStarRow extends StatelessWidget {
  const CustomStarRow({
    super.key,
    required this.numberOfStars,
    required this.color,
  });

  final int numberOfStars;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,

      children: List.generate(numberOfStars, (index) {
        return Icon(Icons.star_border, color: color, size: 20);
      }),
    );
  }
}
