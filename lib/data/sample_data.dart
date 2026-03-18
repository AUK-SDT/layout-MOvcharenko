import 'package:flutter/material.dart';
import '../models/chat_item.dart';
import '../models/message.dart';

// Sample data provider
class SampleData {
  static List<ChatItem> getChats() {
    final now = DateTime.now();
    return [
      ChatItem(
        id: '1',
        name: 'Jane Cooper',
        message: 'Hey! How are you doing?',
        timestamp: now.subtract(const Duration(minutes: 15)),
        avatarColor: '0xFF9C27B0', // Purple
        unreadCount: 2,
        isOnline: true,
      ),
      ChatItem(
        id: '2',
        name: 'Robert Fox',
        message: 'Can you send me the files?',
        timestamp: now.subtract(const Duration(hours: 1)),
        avatarColor: '0xFFFF9800', // Orange
        unreadCount: 1,
        isOnline: true,
      ),
      ChatItem(
        id: '3',
        name: 'Savannah Nguyen',
        message: 'Thanks for your help!',
        timestamp: now.subtract(const Duration(hours: 3)),
        avatarColor: '0xFFE91E63', // Pink
        isPinned: true,
      ),
      ChatItem(
        id: '4',
        name: 'Brooklyn Simmons',
        message: 'See you tomorrow 👋',
        timestamp: now.subtract(const Duration(days: 1, hours: 2)),
        avatarColor: '0xFF009688', // Teal
        isMuted: true,
      ),
      ChatItem(
        id: '5',
        name: 'Kathryn Murphy',
        message: 'That sounds great!',
        timestamp: now.subtract(const Duration(days: 1, hours: 5)),
        avatarColor: '0xFF3F51B5', // Indigo
        isOnline: true,
      ),
      ChatItem(
        id: '6',
        name: 'Jerome Bell',
        message: 'I\'ll check it out',
        timestamp: now.subtract(const Duration(days: 2)),
        avatarColor: '0xFF4CAF50', // Green
      ),
      ChatItem(
        id: '7',
        name: 'Esther Howard',
        message: 'Perfect timing!',
        timestamp: now.subtract(const Duration(days: 3)),
        avatarColor: '0xFFF44336', // Red
        unreadCount: 5,
      ),
      ChatItem(
        id: '8',
        name: 'Cameron Williamson',
        message: 'Let me know when you\'re free',
        timestamp: now.subtract(const Duration(days: 4)),
        avatarColor: '0xFF2196F3', // Blue
      ),
    ];
  }

  static List<Message> getMessagesForChat(String chatId) {
    final now = DateTime.now();
    // Sample conversation
    return [
      Message(
        id: '1',
        text: 'Hey! How are you?',
        timestamp: now.subtract(const Duration(hours: 2)),
        isSentByMe: false,
      ),
      Message(
        id: '2',
        text: 'I\'m doing great! How about you?',
        timestamp: now.subtract(const Duration(hours: 2, minutes: 1)),
        isSentByMe: true,
      ),
      Message(
        id: '3',
        text: 'Pretty good! Working on a new project',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 30)),
        isSentByMe: false,
      ),
      Message(
        id: '4',
        text: 'That sounds exciting! What kind of project?',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 28)),
        isSentByMe: true,
      ),
      Message(
        id: '5',
        text: 'It\'s a Flutter app actually',
        timestamp: now.subtract(const Duration(minutes: 45)),
        isSentByMe: false,
      ),
      Message(
        id: '6',
        text: 'Nice! I love Flutter',
        timestamp: now.subtract(const Duration(minutes: 44)),
        isSentByMe: true,
      ),
      Message(
        id: '7',
        text: 'Yeah it\'s really powerful',
        timestamp: now.subtract(const Duration(minutes: 15)),
        isSentByMe: false,
      ),
    ];
  }

  // Helper to convert hex string to Color
  static Color getColorFromHex(String hexString) {
    // Remove any prefix (0xFF or #)
    String cleanHex = hexString.replaceFirst('0xFF', '').replaceFirst('#', '');

    // If only 6 characters (RGB), add full opacity (FF) at the beginning
    if (cleanHex.length == 6) {
      cleanHex = 'FF$cleanHex';
    }

    return Color(int.parse(cleanHex, radix: 16));
  }
}
