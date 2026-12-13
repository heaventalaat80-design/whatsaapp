import 'package:flutter/material.dart';

class AppColors {
  static const Color green = Color(0xFF168C4B);
  static const Color darkBg = Color(0xFF181818);
  static const Color outgoingGray = Color(0xFF232D36);
}

class ChatMessage {
  final String text;
  final bool isMe;
  final String? imagePath;

  const ChatMessage({
    required this.text,
    required this.isMe,
    this.imagePath,
  });
}

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final bool isMe = message.isMe;

    final BorderRadius borderRadius = isMe
        ? const BorderRadius.only(
      topLeft: Radius.circular(16),
      topRight: Radius.zero,
      bottomLeft: Radius.circular(16),
      bottomRight: Radius.circular(16),
    )
        : const BorderRadius.only(
      topLeft: Radius.zero,
      topRight: Radius.circular(16),
      bottomLeft: Radius.circular(16),
      bottomRight: Radius.circular(16),
    );

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.72,
        ),
        padding: message.imagePath != null
            ? const EdgeInsets.all(8)
            : const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isMe ? AppColors.outgoingGray : AppColors.green,
          borderRadius: borderRadius,
        ),
        child: message.imagePath != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            message.imagePath!,
            fit: BoxFit.contain,
          ),
        )
            : Text(
          message.text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            height: 1.35,
          ),
        ),
      ),
    );
  }
}