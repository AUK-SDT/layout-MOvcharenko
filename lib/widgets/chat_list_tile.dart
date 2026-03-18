import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/chat_item.dart';
import '../theme.dart';
import '../data/sample_data.dart';
import 'chat_avatar.dart';
import 'unread_badge.dart';

// REUSABLE WIDGET: Individual chat list item
// STATELESS - receives data and callbacks, no internal state
class ChatListTile extends StatelessWidget {
  final ChatItem chat;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const ChatListTile({
    super.key,
    required this.chat,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final hasUnread = chat.unreadCount > 0;

    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: hasUnread ? AppTheme.unreadBackgroundColor : AppTheme.backgroundColor,
        ),
        child: Row(
          children: [
            // Avatar with online indicator
            ChatAvatar(
              name: chat.name,
              color: SampleData.getColorFromHex(chat.avatarColor),
              isOnline: chat.isOnline,
            ),
            const SizedBox(width: 12),
            // Chat info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and time row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.name,
                          style: hasUnread ? AppTheme.chatNameUnread : AppTheme.chatName,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (chat.isPinned)
                            const Padding(
                              padding: EdgeInsets.only(right: 4),
                              child: Icon(Icons.push_pin, size: 16, color: Colors.grey),
                            ),
                          if (chat.isMuted)
                            const Padding(
                              padding: EdgeInsets.only(right: 4),
                              child: Icon(Icons.volume_off, size: 16, color: Colors.grey),
                            ),
                          Text(
                            timeago.format(chat.timestamp, locale: 'en_short'),
                            style: hasUnread ? AppTheme.timestampUnread : AppTheme.timestamp,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Message and badge row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.message,
                          style: hasUnread ? AppTheme.chatMessageUnread : AppTheme.chatMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      UnreadBadge(count: chat.unreadCount, isMuted: chat.isMuted),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
