import 'package:animation_task/helpers/theme/app_colors.dart';
import 'package:animation_task/helpers/widgets/custom_star_row.dart';
import 'package:animation_task/helpers/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class HotelCard extends StatefulWidget {
  const HotelCard({super.key});

  @override
  State<HotelCard> createState() => _HotelCardState();
}

class _HotelCardState extends State<HotelCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> moveAnim;

  double heightCard = 178;
  double heightContainer = 0;
  double borderRadius = 24;
  @override
  void initState() {
    // TODO: implement initState
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    moveAnim = Tween(begin: -15.0, end: 0.0).animate(_animationController);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (heightCard == 178) {
          setState(() {
            borderRadius = 5;
            heightCard = 240;
            heightContainer = 124;
            Future.delayed(Duration(milliseconds: 1000), () {
              _animationController.forward();
            });
          });
        } else {
          Future.delayed(Duration(milliseconds: 0), () async {
            await _animationController.reverse();
            setState(() {
              borderRadius = 24;
              heightCard = 178;
              heightContainer = 0;
            });
          });
        }
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 1000),
        decoration: BoxDecoration(
          color: AppColors.backGround,
          borderRadius: BorderRadiusGeometry.circular(borderRadius),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 1000),
              width: double.infinity,
              height: heightCard,
              curve: Curves.easeInOut,

              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/hotel.png"),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadiusGeometry.circular(borderRadius),
              ),
            ),
            AnimatedContainer(
              duration: Duration(milliseconds: 1000),
              height: heightContainer,
              width: double.infinity,
              curve: Curves.easeInOut,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _animationController.value,
                      child: Transform.translate(
                        offset: Offset(moveAnim.value, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                  text: "Grand Hyatt Manila",
                                  size: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                                CustomStarRow(
                                  numberOfStars: 5,
                                  color: Color(0xffEAB308),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            CustomText(
                              text: "Deluxe King Room",
                              size: 16,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: 8),
                            CustomText(
                              text: "Deluxe King Roome a to din I Ansor",
                              size: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
