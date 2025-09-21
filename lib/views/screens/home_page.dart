import 'package:animation_task/controllers/view_control/view_cubit.dart';
import 'package:animation_task/helpers/widgets/custom_app_bar.dart';
import 'package:animation_task/helpers/widgets/custom_text.dart';
import 'package:animation_task/helpers/widgets/nav_bar.dart';
import 'package:animation_task/views/screens/widgets/animated_switcher.dart';
import 'package:animation_task/views/screens/widgets/custom_button.dart';
import 'package:animation_task/views/screens/widgets/hotel_card.dart';
import 'package:animation_task/views/screens/widgets/offers.dart';
import 'package:animation_task/views/screens/widgets/price_range.dart';
import 'package:animation_task/views/screens/widgets/reviews.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../helpers/theme/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        bottomNavigationBar: NavBar(),
        appBar: CustomAppBar(
          title: CustomText(
            text: "Smart Hotel Booking",
            size: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: AppColors.backGround,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 16),
                        HotelCard(),
                        SizedBox(height: 42),
                        SwitcherAnimated(),
                        SizedBox(height: 28),
                        BlocBuilder<ViewCubit, ViewState>(
                          builder: (context, state) {
                            return AnimatedSwitcher(
                              duration: Duration(milliseconds: 1000),
                              switchInCurve: Curves.easeInOut,
                              switchOutCurve: Curves.easeInOut,
                              child: state is ViewOffers ? Offers() : Reviews(),
                            );
                          },
                        ),
                        SizedBox(height: 24),
                        PriceRange(),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                CustomButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
