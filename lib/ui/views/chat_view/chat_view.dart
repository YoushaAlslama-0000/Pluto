// pluto_app/ui/views/test/chat_test/chatview.dart
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/chat_view/chat_controller.dart';
import 'package:pluto_app/ui/views/chat_view/message_bubble.dart';
import 'package:pluto_app/ui/views/main_view/main_binding.dart';
import 'package:pluto_app/ui/views/main_view/main_view.dart';

class ChatView extends GetView<ChatController> {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: Text(
          'Pluto Chatbot',
          style: TextStyle(color: AppColors.whiteColor),
        ),
        leading: InkWell(
          onTap: () {
            Get.off(
              MainView(),
              binding: MainBinding(),
              transition: Transition.fade,
              duration: Duration(milliseconds: 500),
            );
          },
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              bottom: screenWidth(20),
              top: screenWidth(20),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.mainColor,
              size: 30,
            ),
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.blackColor,
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.blackColor,
                  AppColors.blackColor,
                  Color.fromARGB(255, 114, 0, 20),
                  Color.fromARGB(255, 114, 0, 20),
                  Color.fromARGB(255, 0, 0, 0),
                  Color.fromARGB(255, 0, 0, 0),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Column(
            children: [
              // Chat Messages Area
              Expanded(
                child: Obx(() {
                  final itemCount =
                      1 +
                      controller.chatMessages.length +
                      (controller.isLoading.value ? 1 : 0);

                  return ListView.builder(
                    controller: controller.scrollController,
                    padding: const EdgeInsets.all(8.0),
                    itemCount: itemCount,
                    itemBuilder: (context, index) {
                      // --- ITEM 0: THE ROBOT ---
                      if (index == 0) {
                        return Center(
                          child: Lottie.asset(
                            'assets/json/chat_bot.json',
                            width: 200,
                            height: 150,
                          ),
                        );
                      }

                      // --- LAST ITEM: LOADING BUBBLE (if loading) ---
                      if (controller.isLoading.value &&
                          index == itemCount - 1) {
                        // The loading bubble code is now directly here
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                              vertical: 4.0,
                              horizontal: 8.0,
                            ),
                            padding: const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(
                                170,
                                206,
                                18,
                                43,
                              ), // Bot bubble color
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                                bottomLeft: Radius.circular(
                                  4,
                                ), // Non-rounded corner for bot
                                bottomRight: Radius.circular(16),
                              ),
                            ),
                            constraints: BoxConstraints(
                              maxWidth: screenWidth(3),
                            ),
                            child: SpinKitThreeBounce(
                              color: AppColors.whiteColor,
                              size: 20.0,
                            ),
                          ),
                        );
                      }

                      //  MESSAGE BUBBLES
                      // Adjust index to account for the robot at index 0
                      final messageIndex = index - 1;
                      return MessageBubble(
                        message: controller.chatMessages[messageIndex],
                      );
                    },
                  );
                }),
              ),

              // Message Input Area
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller.messageController,
                        decoration: InputDecoration(
                          hintText: 'Type here..',
                          hintStyle: TextStyle(color: Colors.grey[400]),
                          filled: true,
                          fillColor: AppColors.secondBlackColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25.0),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        style: TextStyle(color: AppColors.whiteColor),
                        cursorColor: AppColors.mainColor,
                        onSubmitted: (_) => controller.sendMessage(),
                      ),
                    ),
                    SizedBox(width: screenWidth(20)),
                    FloatingActionButton(
                      onPressed: controller.sendMessage,
                      backgroundColor: AppColors.mainColor,
                      elevation: 0,
                      child: Icon(Icons.send, color: AppColors.whiteColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
