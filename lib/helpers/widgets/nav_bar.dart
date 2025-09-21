import 'package:animation_task/helpers/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 87,
      child: BottomNavigationBar(
        backgroundColor: AppColors.backGround,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        unselectedLabelStyle: GoogleFonts.workSans(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        selectedLabelStyle: GoogleFonts.workSans(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        unselectedItemColor: AppColors.textSecondary,
        selectedItemColor: AppColors.selectedButton,
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_online),
            label: "Bookings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorites",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
