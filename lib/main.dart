import 'package:flutter/material.dart';
import 'chat_screen.dart';

void main() {
  runApp(const WhatsAppChatApp());
}

class WhatsAppChatApp extends StatelessWidget {
  const WhatsAppChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WhatsApp Chat UI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF181818),
        useMaterial3: true,
      ),
      home: const ChatScreen(),
    );
  }
}