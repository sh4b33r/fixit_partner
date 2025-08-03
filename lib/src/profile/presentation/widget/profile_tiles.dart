import 'package:flutter/material.dart';

class ProfileTiles extends StatelessWidget {
  const ProfileTiles(
      {super.key,
      required this.title,
      required this.icon,
      required this.trailing,
      this.istoggle = false});
  final String title;
  final Widget icon;
  final bool istoggle;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon,
      title: Text(title),
      trailing: istoggle
          ? Switch(
              value: true,
              onChanged: (value) {},
            )
          : trailing,
      onTap: () {},
    );
  }
}
