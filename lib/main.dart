import 'package:flutter/material.dart';
import 'theme.dart';
import '/screens/chat_list_screen.dart';

void main() {
  runApp(const TelegramApp());
}

class TelegramApp extends StatelessWidget {
  const TelegramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Telegram Clone',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const ChatListScreen(),
    );
  }
}
