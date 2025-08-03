import 'package:fixit_partner/core/common/widget/submit_button.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/src/onboarding/presentation/widget/upload_image_button.dart';
import 'package:fixit_partner/src/onboarding/presentation/widget/document_image_container.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DocumentAddingScreen extends StatelessWidget {
  const DocumentAddingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: const [
                  Text(
                    'Required Documents',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Text(
                    'Upload your Aadhar/PAN card',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      DocumentImageContainer(),
                      DocumentImageContainer(),
                    ],
                  ),
                  SizedBox(height: 40),
                  Text(
                    'Upload professional certificate (Optional)',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  UploadImageButton()
                ],
              ),
            ),
            SubmitButton(
              text: 'Next',
              onPressed: () {
                context.push(RouteNames.detailsAddingScreen);
              },
              icon: const Icon(
                Icons.arrow_right_alt,
                color: Colors.white,
              ),
            )
          ],
        ),
      ),
    ));
  }
}
