import 'package:flutter/material.dart';

// Centralized theme configuration for the entire app
class AppTheme {
  // Color constants
  static const Color primaryColor = Color(0xFF527DA3);
  static const Color backgroundColor = Colors.white;
  static const Color cardColor = Colors.white;
  static const Color searchBarColor = Color(0xFFEEEEEE);
  static const Color onlineColor = Colors.green;
  static const Color unreadBackgroundColor = Color(0xFFF0F7FF);
  static const Color mutedBadgeColor = Color(0xFF9E9E9E);
  static const Color dividerColor = Color(0xFFE0E0E0);

  // Text styles
  static const TextStyle appBarTitle = TextStyle(
    color: Colors.white,
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle chatName = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static const TextStyle chatNameUnread = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.black87,
  );

  static const TextStyle chatMessage = TextStyle(
    fontSize: 14,
    color: Color(0xFF757575),
  );

  static const TextStyle chatMessageUnread = TextStyle(
    fontSize: 14,
    color: Colors.black87,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle timestamp = TextStyle(
    fontSize: 13,
    color: Color(0xFF757575),
  );

  static const TextStyle timestampUnread = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: primaryColor,
  );

  static const TextStyle badgeText = TextStyle(
    color: Colors.white,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle messageText = TextStyle(
    fontSize: 16,
    color: Colors.black87,
  );

  static const TextStyle messageTime = TextStyle(
    fontSize: 12,
    color: Color(0xFF757575),
  );

  // Theme data
  static ThemeData get theme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
      ),
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        elevation: 0,
        titleTextStyle: appBarTitle,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      useMaterial3: true,
    );
  }
}
