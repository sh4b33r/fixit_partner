import 'package:fixit_partner/core/res/colors.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: changeTab,
      showUnselectedLabels: true,
      selectedLabelStyle: const TextStyle(fontSize: 12),
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home"),
        BottomNavigationBarItem(
            icon: Icon(Icons.headset_mic_outlined),
            activeIcon: Icon(Icons.headset_mic_sharp),
            label: "Help"),
        BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: "Orders"),
        BottomNavigationBarItem(
            activeIcon: Icon(Icons.account_circle),
            icon: Icon(Icons.account_circle_outlined),
            label: "Profile"),
      ],
      selectedItemColor: AppColors.mainColor,
      unselectedItemColor: Colors.grey,
    );
  }

  void changeTab(int index) {
    switch (index) {
      case 0:
        context.go(RouteNames.homeScreen);
        break;
      case 1:
        context.go(RouteNames.helpScreen);
        break;
      case 2:
        context.go(RouteNames.orderScreen);
     case 3:
        context.go(RouteNames.profileScreen);
      default:
        context.go(RouteNames.homeScreen);
        break;
    }
    setState(() {
      currentIndex = index;
    });
  }
}
