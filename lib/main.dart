import 'package:flutter/material.dart';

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

class TelegramChatList extends StatefulWidget {
  const TelegramChatList({super.key});

  @override
  State<TelegramChatList> createState() => _TelegramChatListState();
}

class _TelegramChatListState extends State<TelegramChatList> {
  int _selectedIndex = 2; // Chats tab selected by default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF527DA3),
        elevation: 0,
        title: const Text(
          'Telegram',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem(value: 'New Group', child: Text('New Group')),
                const PopupMenuItem(value: 'New Channel', child: Text('New Channel')),
                const PopupMenuItem(value: 'Contacts', child: Text('Contacts')),
                const PopupMenuItem(value: 'Settings', child: Text('Settings')),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.grey[600]),
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          // Chat List
          Expanded(
            child: ListView(
              children: [
                _buildChatItem(
                  name: 'Jane Cooper',
                  message: 'Hey! How are you doing?',
                  time: '12:45',
                  avatarColor: Colors.purple,
                  unreadCount: 2,
                ),
                _buildChatItem(
                  name: 'Robert Fox',
                  message: 'Can you send me the files?',
                  time: '11:30',
                  avatarColor: Colors.orange,
                  unreadCount: 1,
                ),
                _buildChatItem(
                  name: 'Savannah Nguyen',
                  message: 'Thanks for your help!',
                  time: '10:15',
                  avatarColor: Colors.pink,
                  isPinned: true,
                ),
                _buildChatItem(
                  name: 'Brooklyn Simmons',
                  message: 'See you tomorrow 👋',
                  time: 'Yesterday',
                  avatarColor: Colors.teal,
                ),
                _buildChatItem(
                  name: 'Kathryn Murphy',
                  message: 'That sounds great!',
                  time: 'Yesterday',
                  avatarColor: Colors.indigo,
                ),
                _buildChatItem(
                  name: 'Jerome Bell',
                  message: 'I\'ll check it out',
                  time: 'Monday',
                  avatarColor: Colors.green,
                ),
                _buildChatItem(
                  name: 'Esther Howard',
                  message: 'Perfect timing!',
                  time: 'Monday',
                  avatarColor: Colors.red,
                ),
                _buildChatItem(
                  name: 'Cameron Williamson',
                  message: 'Let me know when you\'re free',
                  time: 'Sunday',
                  avatarColor: Colors.blue,
                ),
                _buildChatItem(
                  name: 'Courtney Henry',
                  message: 'Sounds good to me',
                  time: 'Sunday',
                  avatarColor: Colors.amber,
                ),
                _buildChatItem(
                  name: 'Darrell Steward',
                  message: 'I\'m on my way',
                  time: 'Saturday',
                  avatarColor: Colors.cyan,
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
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

  Widget _buildChatItem({
    required String name,
    required String message,
    required String time,
    required Color avatarColor,
    int? unreadCount,
    bool isPinned = false,
  }) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Avatar
            CircleAvatar(
              radius: 28,
              backgroundColor: avatarColor,
              child: Text(
                name[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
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
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Row(
                        children: [
                          if (isPinned)
                            const Padding(
                              padding: EdgeInsets.only(right: 4),
                              child: Icon(
                                Icons.push_pin,
                                size: 16,
                                color: Colors.grey,
                              ),
                            ),
                          Text(
                            time,
                            style: TextStyle(
                              fontSize: 13,
                              color: unreadCount != null && unreadCount > 0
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
                          message,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (unreadCount != null && unreadCount > 0)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF527DA3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            unreadCount.toString(),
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
}