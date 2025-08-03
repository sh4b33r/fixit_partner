import 'package:fixit_partner/core/services/injection_container.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/core/services/router.dart';
import 'package:fixit_partner/src/preference/domain/usecase/set_preference_usecase.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  _ProfileEditScreenState createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController languageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/reddy.png'),
            ),
            SizedBox(height: 20),

            // Name
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),

            // Phone Number
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: 'Phone Number'),
            ),

            // Location
            TextFormField(
              controller: locationController,
              decoration: InputDecoration(labelText: 'Location'),
            ),

            // Language
            TextFormField(
              controller: languageController,
              decoration: InputDecoration(labelText: 'Language'),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
               
              },
              child: Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
}
