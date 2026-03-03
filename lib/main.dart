import 'package:flutter/material.dart';
// NEW: Import timeago package for human-readable relative timestamps
// This package converts DateTime objects to strings like "2 minutes ago", "1 hour ago", etc.
import 'package:timeago/timeago.dart' as timeago;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Telegram Clone',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const TelegramChatList(),
    );
  }
}

// NEW: Chat data model - replaces loose variables for type safety and organization
class ChatItem {
  final String id;
  final String name;
  final String message;
  // NEW: Changed from String to DateTime for proper time handling with timeago package
  final DateTime timestamp;
  final Color avatarColor;
  int unreadCount;
  bool isPinned;
  bool isMuted;
  bool isOnline;

  ChatItem({
    required this.id,
    required this.name,
    required this.message,
    required this.timestamp,
    required this.avatarColor,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isMuted = false,
    this.isOnline = false,
  });
}

class TelegramChatList extends StatefulWidget {
  const TelegramChatList({super.key});

  @override
  State<TelegramChatList> createState() => _TelegramChatListState();
}

class _TelegramChatListState extends State<TelegramChatList> {
  int _selectedIndex = 2; // Chats tab selected by default
  // NEW: Search state management - allows toggling between normal and search mode
  bool _isSearching = false;
  // NEW: TextEditingController to manage search input and listen to changes
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // NEW: Using List<ChatItem> model instead of building widgets directly
  // This separates data from presentation - better for state management
  late List<ChatItem> _allChats;

  @override
  void initState() {
    super.initState();
    // NEW: Initialize chat data with DateTime objects for timeago package
    // In real app, this would come from API/database
    final now = DateTime.now();
    _allChats = [
      ChatItem(
        id: '1',
        name: 'Jane Cooper',
        message: 'Hey! How are you doing?',
        timestamp: now.subtract(const Duration(minutes: 15)), // 15 min ago
        avatarColor: Colors.purple,
        unreadCount: 2,
        isOnline: true,
      ),
      ChatItem(
        id: '2',
        name: 'Robert Fox',
        message: 'Can you send me the files?',
        timestamp: now.subtract(const Duration(hours: 1)), // 1 hour ago
        avatarColor: Colors.orange,
        unreadCount: 1,
        isOnline: true,
      ),
      ChatItem(
        id: '3',
        name: 'Savannah Nguyen',
        message: 'Thanks for your help!',
        timestamp: now.subtract(const Duration(hours: 3)), // 3 hours ago
        avatarColor: Colors.pink,
        isPinned: true,
      ),
      ChatItem(
        id: '4',
        name: 'Brooklyn Simmons',
        message: 'See you tomorrow 👋',
        timestamp: now.subtract(const Duration(days: 1, hours: 2)), // Yesterday
        avatarColor: Colors.teal,
        isMuted: true,
      ),
      ChatItem(
        id: '5',
        name: 'Kathryn Murphy',
        message: 'That sounds great!',
        timestamp: now.subtract(const Duration(days: 1, hours: 5)), // Yesterday
        avatarColor: Colors.indigo,
        isOnline: true,
      ),
      ChatItem(
        id: '6',
        name: 'Jerome Bell',
        message: 'I\'ll check it out',
        timestamp: now.subtract(const Duration(days: 2)), // 2 days ago
        avatarColor: Colors.green,
      ),
      ChatItem(
        id: '7',
        name: 'Esther Howard',
        message: 'Perfect timing!',
        timestamp: now.subtract(const Duration(days: 3)), // 3 days ago
        avatarColor: Colors.red,
        unreadCount: 5,
      ),
      ChatItem(
        id: '8',
        name: 'Cameron Williamson',
        message: 'Let me know when you\'re free',
        timestamp: now.subtract(const Duration(days: 4)), // 4 days ago
        avatarColor: Colors.blue,
      ),
      ChatItem(
        id: '9',
        name: 'Courtney Henry',
        message: 'Sounds good to me',
        timestamp: now.subtract(const Duration(days: 5)), // 5 days ago
        avatarColor: Colors.amber,
        isPinned: true,
      ),
      ChatItem(
        id: '10',
        name: 'Darrell Steward',
        message: 'I\'m on my way',
        timestamp: now.subtract(const Duration(days: 6)), // 6 days ago
        avatarColor: Colors.cyan,
      ),
      ChatItem(
        id: '11',
        name: 'Albert Flores',
        message: 'Great work today!',
        timestamp: now.subtract(const Duration(days: 7)), // 1 week ago
        avatarColor: Colors.deepOrange,
        unreadCount: 3,
      ),
      ChatItem(
        id: '12',
        name: 'Kristin Watson',
        message: 'See you at the meeting',
        timestamp: now.subtract(const Duration(days: 8)), // 8 days ago
        avatarColor: Colors.lightBlue,
      ),
      ChatItem(
        id: '13',
        name: 'Guy Hawkins',
        message: 'Thanks for the update',
        timestamp: now.subtract(const Duration(days: 10)), // 10 days ago
        avatarColor: Colors.deepPurple,
        isMuted: true,
      ),
      ChatItem(
        id: '14',
        name: 'Arlene McCoy',
        message: 'Looking forward to it!',
        timestamp: now.subtract(const Duration(days: 14)), // 2 weeks ago
        avatarColor: Colors.pinkAccent,
      ),
      ChatItem(
        id: '15',
        name: 'Floyd Miles',
        message: 'Got it, will do',
        timestamp: now.subtract(const Duration(days: 20)), // 20 days ago
        avatarColor: Colors.tealAccent,
        unreadCount: 1,
      ),
    ];

    // NEW: Add listener to search controller to trigger rebuild on text change
    // This enables real-time search filtering
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    // NEW: Clean up controller to prevent memory leaks
    // Always dispose controllers in dispose() method
    _searchController.dispose();
    super.dispose();
  }

  // NEW: Computed property (getter) for filtered chats
  // Recalculates automatically when _searchQuery or _allChats changes
  List<ChatItem> get _filteredChats {
    if (_searchQuery.isEmpty) {
      return _allChats;
    }
    return _allChats.where((chat) {
      return chat.name.toLowerCase().contains(_searchQuery) ||
          chat.message.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  // NEW: Computed property for sorting - pinned chats first, then by timestamp
  // This keeps the list organized automatically
  List<ChatItem> get _sortedChats {
    final chats = List<ChatItem>.from(_filteredChats);
    chats.sort((a, b) {
      // Pinned chats always at top
      if (a.isPinned && !b.isPinned) return -1;
      if (!a.isPinned && b.isPinned) return 1;
      // Then sort by most recent timestamp
      return b.timestamp.compareTo(a.timestamp);
    });
    return chats;
  }

  // NEW: State management methods - each wrapped in setState() to trigger rebuild
  void _togglePin(String chatId) {
    setState(() {
      final chat = _allChats.firstWhere((c) => c.id == chatId);
      chat.isPinned = !chat.isPinned;
    });
  }

  void _toggleMute(String chatId) {
    setState(() {
      final chat = _allChats.firstWhere((c) => c.id == chatId);
      chat.isMuted = !chat.isMuted;
    });
  }

  void _markAsRead(String chatId) {
    setState(() {
      final chat = _allChats.firstWhere((c) => c.id == chatId);
      chat.unreadCount = 0;
    });
  }

  void _deleteChat(String chatId) {
    setState(() {
      _allChats.removeWhere((c) => c.id == chatId);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Chat deleted'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final sortedChats = _sortedChats;
    // NEW: Calculate total unread count using fold
    // fold accumulates values across the list
    final totalUnread = _allChats.fold<int>(
      0,
          (sum, chat) => sum + chat.unreadCount,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF527DA3),
        elevation: 0,
        // NEW: Dynamic title - shows TextField when searching, Text when not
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
            : const Text(
          'Telegram',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          // NEW: Dynamic icon - close when searching, search when not
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search,
                color: Colors.white),
            onPressed: _toggleSearch,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              if (value == 'Mark all as read') {
                // NEW: Mark all chats as read at once
                setState(() {
                  for (var chat in _allChats) {
                    chat.unreadCount = 0;
                  }
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('All chats marked as read')),
                );
              }
            },
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem(
                    value: 'New Group', child: Text('New Group')),
                const PopupMenuItem(
                    value: 'New Channel', child: Text('New Channel')),
                const PopupMenuItem(value: 'Contacts', child: Text('Contacts')),
                const PopupMenuItem(
                    value: 'Mark all as read', child: Text('Mark all as read')),
                const PopupMenuItem(value: 'Settings', child: Text('Settings')),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // NEW: Info bar showing total unread count (only when not searching)
          if (totalUnread > 0 && !_isSearching)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.blue[50],
              child: Row(
                children: [
                  Icon(Icons.mail, size: 16, color: Colors.blue[700]),
                  const SizedBox(width: 8),
                  Text(
                    '$totalUnread unread message${totalUnread > 1 ? 's' : ''}',
                    style: TextStyle(
                      color: Colors.blue[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          // NEW: Search result counter
          if (_isSearching && _searchQuery.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.grey[100],
              child: Row(
                children: [
                  Text(
                    'Found ${sortedChats.length} chat${sortedChats.length != 1 ? 's' : ''}',
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          // NEW: Changed from ListView to ListView.builder for better performance
          // ListView.builder only builds visible items (lazy loading)
          Expanded(
            child: sortedChats.isEmpty
                ? // NEW: Empty state when no chats found
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off,
                      size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No chats found',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: sortedChats.length,
              // NEW: itemBuilder only called for visible items - much better performance
              itemBuilder: (context, index) {
                final chat = sortedChats[index];
                // NEW: Dismissible widget for swipe-to-action
                // Swipe right = mark as read, swipe left = delete
                return Dismissible(
                  key: Key(chat.id), // Unique key required for Dismissible
                  // Background when swiping right (mark as read)
                  background: Container(
                    color: Colors.green,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(Icons.done_all,
                        color: Colors.white, size: 28),
                  ),
                  // Background when swiping left (delete)
                  secondaryBackground: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete,
                        color: Colors.white, size: 28),
                  ),
                  // NEW: confirmDismiss allows us to intercept and confirm/cancel dismiss
                  confirmDismiss: (direction) async {
                    if (direction == DismissDirection.startToEnd) {
                      // Swipe right - mark as read, don't dismiss
                      _markAsRead(chat.id);
                      return false;
                    } else {
                      // Swipe left - show confirmation dialog before deleting
                      return await showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Delete Chat'),
                          content: Text(
                              'Delete chat with ${chat.name}?'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(context, true),
                              child: const Text('Delete',
                                  style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                  onDismissed: (direction) {
                    if (direction == DismissDirection.endToStart) {
                      _deleteChat(chat.id);
                    }
                  },
                  child: _buildChatItem(chat),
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
        backgroundColor: const Color(0xFF527DA3),
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF527DA3),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts),
            label: 'Contacts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone),
            label: 'Calls',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildChatItem(ChatItem chat) {
    return InkWell(
      onTap: () {
        // NEW: Auto-mark as read when tapping on unread chat
        if (chat.unreadCount > 0) {
          _markAsRead(chat.id);
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opening chat with ${chat.name}')),
        );
      },
      // NEW: Long press to show options menu
      onLongPress: () {
        _showChatOptions(chat);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        // NEW: Subtle background color for unread chats
        decoration: BoxDecoration(
          color: chat.unreadCount > 0 ? Colors.blue[50]?.withOpacity(0.3) : Colors.white,
        ),
        child: Row(
          children: [
            // NEW: Avatar with online status indicator (stacked widgets)
            Stack(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: chat.avatarColor,
                  child: Text(
                    chat.name[0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                // NEW: Green dot positioned at bottom-right if user is online
                if (chat.isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            // Chat Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.name,
                          // NEW: Bold text for unread chats
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: chat.unreadCount > 0
                                ? FontWeight.w700
                                : FontWeight.w600,
                            color: Colors.black87,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          // NEW: Show pin icon for pinned chats
                          if (chat.isPinned)
                            const Padding(
                              padding: EdgeInsets.only(right: 4),
                              child: Icon(
                                Icons.push_pin,
                                size: 16,
                                color: Colors.grey,
                              ),
                            ),
                          // NEW: Show mute icon for muted chats
                          if (chat.isMuted)
                            const Padding(
                              padding: EdgeInsets.only(right: 4),
                              child: Icon(
                                Icons.volume_off,
                                size: 16,
                                color: Colors.grey,
                              ),
                            ),
                          // NEW: Using timeago package to format timestamps
                          // Converts DateTime to human-readable relative time
                          Text(
                            timeago.format(chat.timestamp, locale: 'en_short'),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: chat.unreadCount > 0
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: chat.unreadCount > 0
                                  ? const Color(0xFF527DA3)
                                  : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.message,
                          // NEW: Different styling for unread messages
                          style: TextStyle(
                            fontSize: 14,
                            color: chat.unreadCount > 0
                                ? Colors.black87
                                : Colors.grey[700],
                            fontWeight: chat.unreadCount > 0
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      // NEW: Unread badge with count
                      if (chat.unreadCount > 0)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            // NEW: Grey badge for muted chats, blue for normal
                            color: chat.isMuted
                                ? Colors.grey[400]
                                : const Color(0xFF527DA3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            // NEW: Show "99+" for counts over 99
                            chat.unreadCount > 99
                                ? '99+'
                                : chat.unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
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

  // NEW: Bottom sheet with chat options (pin, mute, mark as read, delete)
  void _showChatOptions(ChatItem chat) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(chat.isPinned ? Icons.push_pin_outlined : Icons.push_pin),
                title: Text(chat.isPinned ? 'Unpin' : 'Pin'),
                onTap: () {
                  Navigator.pop(context);
                  _togglePin(chat.id);
                },
              ),
              ListTile(
                leading: Icon(chat.isMuted ? Icons.volume_up : Icons.volume_off),
                title: Text(chat.isMuted ? 'Unmute' : 'Mute'),
                onTap: () {
                  Navigator.pop(context);
                  _toggleMute(chat.id);
                },
              ),
              if (chat.unreadCount > 0)
                ListTile(
                  leading: const Icon(Icons.done_all),
                  title: const Text('Mark as read'),
                  onTap: () {
                    Navigator.pop(context);
                    _markAsRead(chat.id);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text('Delete', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Delete Chat'),
                      content: Text('Delete chat with ${chat.name}?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _deleteChat(chat.id);
                          },
                          child: const Text('Delete',
                              style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}