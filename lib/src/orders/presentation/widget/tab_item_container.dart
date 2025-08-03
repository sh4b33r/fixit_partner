import 'package:fixit_partner/core/res/colors.dart';
import 'package:flutter/material.dart';

class TabItemContainer extends StatelessWidget {
  const TabItemContainer(
      {super.key, required this.selected, required this.text});
  final bool selected;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
          color: selected ? AppColors.mainColor : AppColors.white,
          borderRadius: BorderRadius.circular(8),
          border: selected ? null : Border.all(color: AppColors.mainColor)),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
            fontSize: 13,
            color: selected ? AppColors.white : AppColors.mainColor,
            fontWeight: FontWeight.w600),
      ),
    );
  }
}
