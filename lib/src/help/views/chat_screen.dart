import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:fixit_partner/src/help/widget/single_chat.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
             context.pop();
            },
            icon: const Icon(Icons.arrow_back_outlined)),
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(children: [
              const CircleAvatar(),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  height: 12,
                  width: 12,
                  decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(100)),
                ),
              ),
            ]),
            const SizedBox(width: 10),
            const Column(
              children: [
                Text(
                  'Admin',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  'online',
                  style: TextStyle(fontSize: 10),
                ),
              ],
            ),
            const SizedBox(width: 20)
          ],
        ),
        actions: [
          IconButton(
              onPressed: () {
                // GoRouter.of(context).pop();
              },
              icon: const Icon(Icons.more_vert_outlined)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: const [
                SingleChat(
                  isSender: true,
                  text: 'hai goodmoringin',
                ),
                SingleChat(
                  isSender: false,
                  text: 'hai goodmoringin',
                ),
                SingleChat(
                  isSender: true,
                  text: 'hai goodmoringin',
                ),
              ],
            ),
          ),
          MessageBar(
            messageBarColor: const Color.fromARGB(255, 244, 244, 244),
            messageBarHintStyle: const TextStyle(fontSize: 14),
          )
        ],
      ),
    );
  }
}
