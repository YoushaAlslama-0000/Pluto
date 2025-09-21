// pluto_app/ui/views/test/chat_test/chatcontroller.dart
import 'dart:async';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Define MessageSender enum and ChatMessage class
enum MessageSender { user, bot }

class ChatMessage {
  final String text;
  final MessageSender sender;
  ChatMessage({required this.text, required this.sender});
}

class ChatController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final RxBool isLoading = false.obs;
  final RxList<ChatMessage> chatMessages = <ChatMessage>[].obs;

  final String projectId = 'plutogames-820';
  final String locationId = 'us-central1';
  final String modelId = 'gemini-pro';

  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 2), () {
      _typeMessage(
        "Hi! I'm Pluto Chatbot ^_^\nHow can I help you today?",
        MessageSender.bot,
      );
    });
  }

  Future<void> _typeMessage(String text, MessageSender sender) async {
    chatMessages.add(ChatMessage(text: '', sender: sender));
    _scrollToBottom();

    String currentText = '';
    for (int i = 0; i < text.length; i++) {
      currentText += text[i];
      chatMessages[chatMessages.length - 1] = ChatMessage(
        text: currentText,
        sender: sender,
      );
      await Future.delayed(const Duration(milliseconds: 35));
    }
    _scrollToBottom();
  }

  Future<http.Client> getAuthenticatedClient() async {
    // ... (This function remains unchanged)
    try {
      final serviceAccountKey = await rootBundle.loadString(
        'assets/plutogames-820-eaa597d820c3.json',
      );
      final credentials = ServiceAccountCredentials.fromJson(
        jsonDecode(serviceAccountKey),
      );
      return await clientViaServiceAccount(credentials, [
        'https://www.googleapis.com/auth/cloud-platform',
      ]);
    } catch (e) {
      print('Error getting authenticated client: $e');
      rethrow;
    }
  }

  Future<void> sendMessage() async {
    final String message = messageController.text.trim();
    if (message.isEmpty) return;

    chatMessages.add(ChatMessage(text: message, sender: MessageSender.user));
    messageController.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    _scrollToBottom();

    isLoading.value = true;
    _scrollToBottom(); // scroll when loading starts

    String geminiReply = '';
    bool success = false;
    http.Client? client;

    try {
      // ... (API call logic remains unchanged)
      client = await getAuthenticatedClient();
      final String apiUrl =
          'https://$locationId-aiplatform.googleapis.com/v1/projects/$projectId/locations/$locationId/publishers/google/models/$modelId:generateContent';
      final response = await client.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': message},
              ],
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data['candidates']?[0]?['content']?['parts']?[0]?['text'] != null) {
          geminiReply = data['candidates'][0]['content']['parts'][0]['text'];
          success = true;
        } else {
          geminiReply = 'Error parsing response from Gemini.';
        }
      } else {
        geminiReply = 'Error: ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      geminiReply = 'Failed to connect to the server. Please try again.';
    } finally {
      isLoading.value = false;
      client?.close();
    }

    if (success) {
      await _typeMessage(geminiReply, MessageSender.bot);
    } else {
      chatMessages.add(
        ChatMessage(text: geminiReply, sender: MessageSender.bot),
      );
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
