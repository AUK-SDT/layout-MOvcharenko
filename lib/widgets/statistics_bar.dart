import 'package:flutter/material.dart';
import '../theme.dart';

// Statistics bar showing unread count
class StatisticsBar extends StatelessWidget {
  final int unreadCount;

  const StatisticsBar({
    super.key,
    required this.unreadCount,
  });

  @override
  Widget build(BuildContext context) {
    if (unreadCount == 0) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.blue[50],
      child: Row(
        children: [
          Icon(Icons.mail, size: 16, color: Colors.blue[700]),
          const SizedBox(width: 8),
          Text(
            '$unreadCount unread message${unreadCount > 1 ? 's' : ''}',
            style: TextStyle(
              color: Colors.blue[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
