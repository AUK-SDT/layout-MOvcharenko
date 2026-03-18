import 'package:flutter/material.dart';
import '../models/chat_item.dart';
import '../data/sample_data.dart';
import '../widgets/chat_list_tile.dart';
import '../widgets/statistics_bar.dart';
import '../theme.dart';
import 'chat_screen.dart';

// Main chat list screen
class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  late List<ChatItem> _allChats;
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _allChats = SampleData.getChats();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
    });
  }

  List<ChatItem> get _filteredChats {
    if (_searchQuery.isEmpty) return _allChats;
    return _allChats.where((chat) {
      return chat.name.toLowerCase().contains(_searchQuery) ||
          chat.message.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  List<ChatItem> get _sortedChats {
    final chats = List<ChatItem>.from(_filteredChats);
    chats.sort((a, b) {
      if (a.isPinned && !b.isPinned) return -1;
      if (!a.isPinned && b.isPinned) return 1;
      return b.timestamp.compareTo(a.timestamp);
    });
    return chats;
  }

  int get _totalUnread => _allChats.fold<int>(
        0,
        (sum, chat) => sum + chat.unreadCount,
      );

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
      }
    });
  }

  void _onChatTap(ChatItem chat) {
    // Mark as read
    if (chat.unreadCount > 0) {
      setState(() {
        final index = _allChats.indexWhere((c) => c.id == chat.id);
        if (index != -1) {
          _allChats[index] = chat.copyWith(unreadCount: 0);
        }
      });
    }

    // Navigate to chat screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(chat: chat),
      ),
    );
  }

  void _onChatLongPress(ChatItem chat) {
    _showChatOptions(chat);
  }

  void _showChatOptions(ChatItem chat) {
    showModalBottomSheet(
      context: context,
      builder: (context) => _ChatOptionsSheet(
        chat: chat,
        onPin: () => _togglePin(chat),
        onMute: () => _toggleMute(chat),
        onMarkAsRead: chat.unreadCount > 0 ? () => _markAsRead(chat) : null,
        onDelete: () => _deleteChat(chat),
      ),
    );
  }

  void _togglePin(ChatItem chat) {
    setState(() {
      final index = _allChats.indexWhere((c) => c.id == chat.id);
      if (index != -1) {
        _allChats[index] = chat.copyWith(isPinned: !chat.isPinned);
      }
    });
  }

  void _toggleMute(ChatItem chat) {
    setState(() {
      final index = _allChats.indexWhere((c) => c.id == chat.id);
      if (index != -1) {
        _allChats[index] = chat.copyWith(isMuted: !chat.isMuted);
      }
    });
  }

  void _markAsRead(ChatItem chat) {
    setState(() {
      final index = _allChats.indexWhere((c) => c.id == chat.id);
      if (index != -1) {
        _allChats[index] = chat.copyWith(unreadCount: 0);
      }
    });
  }

  void _deleteChat(ChatItem chat) {
    setState(() {
      _allChats.removeWhere((c) => c.id == chat.id);
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chat deleted')),
      );
    }
  }

  void _markAllAsRead() {
    setState(() {
      _allChats = _allChats.map((chat) => chat.copyWith(unreadCount: 0)).toList();
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All chats marked as read')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final sortedChats = _sortedChats;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: 'Search chats...',
                  hintStyle: TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                ),
              )
            : const Text('Telegram'),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'mark_all_read') {
                _markAllAsRead();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'new_group', child: Text('New Group')),
              const PopupMenuItem(value: 'contacts', child: Text('Contacts')),
              const PopupMenuItem(value: 'mark_all_read', child: Text('Mark all as read')),
              const PopupMenuItem(value: 'settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          if (!_isSearching) StatisticsBar(unreadCount: _totalUnread),
          if (_isSearching && _searchQuery.isNotEmpty)
            _SearchResultsBar(count: sortedChats.length),
          Expanded(
            child: sortedChats.isEmpty
                ? const _EmptyState()
                : ListView.builder(
                    itemCount: sortedChats.length,
                    itemBuilder: (context, index) {
                      final chat = sortedChats[index];
                      return Dismissible(
                        key: Key(chat.id),
                        background: const _DismissBackground(
                          alignment: Alignment.centerLeft,
                          color: Colors.green,
                          icon: Icons.done_all,
                        ),
                        secondaryBackground: const _DismissBackground(
                          alignment: Alignment.centerRight,
                          color: Colors.red,
                          icon: Icons.delete,
                        ),
                        confirmDismiss: (direction) async {
                          if (direction == DismissDirection.startToEnd) {
                            _markAsRead(chat);
                            return false;
                          } else {
                            return await _confirmDelete(chat);
                          }
                        },
                        onDismissed: (direction) {
                          if (direction == DismissDirection.endToStart) {
                            _deleteChat(chat);
                          }
                        },
                        child: ChatListTile(
                          chat: chat,
                          onTap: () => _onChatTap(chat),
                          onLongPress: () => _onChatLongPress(chat),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('New message')),
          );
        },
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }

  Future<bool> _confirmDelete(ChatItem chat) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete Chat'),
            content: Text('Delete chat with ${chat.name}?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Delete', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ) ??
        false;
  }
}

class _SearchResultsBar extends StatelessWidget {
  final int count;

  const _SearchResultsBar({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.grey[100],
      child: Row(
        children: [
          Text(
            'Found $count chat${count != 1 ? 's' : ''}',
            style: TextStyle(color: Colors.grey[700], fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No chats found',
            style: TextStyle(color: Colors.grey[600], fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _DismissBackground extends StatelessWidget {
  final Alignment alignment;
  final Color color;
  final IconData icon;

  const _DismissBackground({
    required this.alignment,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      alignment: alignment,
      padding: EdgeInsets.only(
        left: alignment == Alignment.centerLeft ? 20 : 0,
        right: alignment == Alignment.centerRight ? 20 : 0,
      ),
      child: Icon(icon, color: Colors.white, size: 28),
    );
  }
}

class _ChatOptionsSheet extends StatelessWidget {
  final ChatItem chat;
  final VoidCallback onPin;
  final VoidCallback onMute;
  final VoidCallback? onMarkAsRead;
  final VoidCallback onDelete;

  const _ChatOptionsSheet({
    required this.chat,
    required this.onPin,
    required this.onMute,
    this.onMarkAsRead,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(chat.isPinned ? Icons.push_pin_outlined : Icons.push_pin),
            title: Text(chat.isPinned ? 'Unpin' : 'Pin'),
            onTap: () {
              Navigator.pop(context);
              onPin();
            },
          ),
          ListTile(
            leading: Icon(chat.isMuted ? Icons.volume_up : Icons.volume_off),
            title: Text(chat.isMuted ? 'Unmute' : 'Mute'),
            onTap: () {
              Navigator.pop(context);
              onMute();
            },
          ),
          if (onMarkAsRead != null)
            ListTile(
              leading: const Icon(Icons.done_all),
              title: const Text('Mark as read'),
              onTap: () {
                Navigator.pop(context);
                onMarkAsRead!();
              },
            ),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: const Text('Delete', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              onDelete();
            },
          ),
        ],
      ),
    );
  }
}
