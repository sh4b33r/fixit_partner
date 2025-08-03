import 'package:fixit_partner/core/res/colors.dart';
import 'package:fixit_partner/core/services/injection_container.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/src/preference/domain/usecase/set_preference_usecase.dart';
import 'package:fixit_partner/src/profile/presentation/widget/profile_tiles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundImage: AssetImage('assets/images/reddy.png'),
                radius: 55,
              ),
            ],
          )),
          SizedBox(
            height: 10,
          ),
          Center(
              child: Text(
            "Chaithanya Reddy",
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          )),
          SizedBox(height: 30),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Account',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          InkWell(
              onTap: () =>context.push(RouteNames.profileEditScreen),
              child: ProfileTiles(
                  title: "Edit Profile",
                  trailing: const Icon(Icons.arrow_forward_ios),
                  icon: Icon(Icons.person))),
          ProfileTiles(
              title: "Notification",
              trailing: const Icon(Icons.arrow_forward_ios),
              icon: Icon(Icons.notifications),
              istoggle: true),
          ProfileTiles(
              title: "Privacy",
              trailing: const Icon(Icons.arrow_forward_ios),
              icon: Icon(Icons.lock)),
         
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Support & About',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ProfileTiles(
              title: "Help & Support",
              trailing: const Icon(Icons.arrow_forward_ios),
              icon: Icon(Icons.help)),
          ProfileTiles(
              title: "Terms and Policies",
              trailing: const Icon(Icons.arrow_forward_ios),
              icon: Icon(Icons.info)),
          const Spacer(),
          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              icon: const Icon(Icons.logout, color: Colors.white),
              label:
                  const Text('LOG OUT', style: TextStyle(color: Colors.white)),
              onPressed: () async{
                 // just give for log out. not proper architecture
                print('working');
                await SetPreferenceUsecase(sharedPreferenceRepository: sl())(
                    key: 'accessToken', value: '');
                context.go(RouteNames.initialRoute);
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
