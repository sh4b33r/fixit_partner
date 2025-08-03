import 'package:fixit_partner/core/res/image_constant.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/core/services/router.dart';
import 'package:fixit_partner/src/help/widget/help_category_container.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          // leading: IconButton(
          //     onPressed: () {
          //       // GoRouter.of(context).pop();
          //     },
          //     icon: const Icon(Icons.arrow_back_outlined)),
          ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListView(
          children: [
            SizedBox(
              height: 250,
              child: Image.asset(ImageStrings.helpImage),
            ),
            const Text(
              'How can we help you ?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              'Contact us via',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            HelpCategoryContainer(
                onTap: () {},
                icon: const Icon(Icons.call_outlined),
                text: 'Talk to us'),
            HelpCategoryContainer(
              onTap: () {
                context.push(RouteNames.chatScreen);
              },
              icon: const Icon(Icons.chat_outlined),
              text: 'Chat with us',
            ),
            HelpCategoryContainer(
                onTap: () {},
                imagepath: ImageStrings.whatsapplogo,
                text: 'Connect to Whatsapp'),
            HelpCategoryContainer(
                onTap: () {}, imagepath: ImageStrings.gmaillogo, text: 'Mail')
          ],
        ),
      ),
    );
  }
}
