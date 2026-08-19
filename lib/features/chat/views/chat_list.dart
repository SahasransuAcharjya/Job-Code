import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/chat_model.dart';
import '../../../models/user_model.dart';
import '../../../services/mock_data_service.dart';
import '../../../utils/extensions.dart';
import 'chat_screen.dart';

class ChatList extends StatefulWidget {
  const ChatList({super.key});

  @override
  _ChatListState createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<ChatMessage> _messages = [];
  List<ConnectionRequest> _connectionRequests = [];
  List<User> _users = [];
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  void _loadData() {
    _messages = MockDataService.getChatMessages();
    _connectionRequests = MockDataService.getConnectionRequests();
    _users = MockDataService.getUsers();
  }

  List<User> get _filteredUsers {
    if (_searchQuery.isEmpty) {
      return _users.where((user) => user.id != '1').toList(); // Exclude current user
    }
    return _users
        .where((user) =>
            user.id != '1' &&
            (user.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                user.email.toLowerCase().contains(_searchQuery.toLowerCase())))
        .toList();
  }

  List<ChatMessage> get _globalMessages {
    return _messages.where((msg) => msg.receiverId == '0').toList();
  }

  // Get direct messages grouped by conversation
  Map<String, List<ChatMessage>> get _directMessages {
    Map<String, List<ChatMessage>> conversations = {};

    for (var msg in _messages) {
      if (msg.receiverId == '0') continue; // Skip global messages

      String conversationId;
      String otherUserId;

      if (msg.senderId == '1') {
        // Current user is sender
        conversationId = '1-${msg.receiverId}';
        otherUserId = msg.receiverId;
      } else if (msg.receiverId == '1') {
        // Current user is receiver
        conversationId = '1-${msg.senderId}';
        otherUserId = msg.senderId;
      } else {
        continue; // Skip messages not related to current user
      }

      if (!conversations.containsKey(conversationId)) {
        conversations[conversationId] = [];
      }
      conversations[conversationId]!.add(msg);
    }

    // Sort conversations by most recent message
    conversations.forEach((key, messages) {
      messages.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    });

    return conversations;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Direct Messages'),
            Tab(text: 'Global Chat'),
            Tab(text: 'Connections'),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search messages and users...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildDirectMessagesTab(),
                _buildGlobalChatTab(),
                _buildConnectionsTab(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _tabController.index == 2
          ? FloatingActionButton(
              onPressed: _showAddConnectionDialog,
              backgroundColor: AppColors.tealBlue,
              child: const Icon(Icons.person_add),
            )
          : null,
    );
  }

  Widget _buildDirectMessagesTab() {
    final conversations = _directMessages;

    if (conversations.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No conversations yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.deepGray,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Start a new conversation from the Connections tab',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: conversations.length,
      itemBuilder: (context, index) {
        final conversationId = conversations.keys.elementAt(index);
        final messages = conversations[conversationId]!;
        final latestMessage = messages.first;

        // Determine the other user in the conversation
        String otherUserId;
        if (latestMessage.senderId == '1') {
          otherUserId = latestMessage.receiverId;
        } else {
          otherUserId = latestMessage.senderId;
        }

        // Find user info
        final otherUser = _users.firstWhere(
          (user) => user.id == otherUserId,
          orElse: () => User(
            id: otherUserId,
            name: 'Unknown User',
            email: '',
            photoUrl: '',
            role: UserRole.student,
          ),
        );

        return _buildChatListItem(
          otherUser.name,
          otherUser.photoUrl,
          latestMessage.message,
          latestMessage.timestamp,
          latestMessage.isRead,
          () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatScreen(
                  conversationId: conversationId,
                  receiverId: otherUserId,
                  receiverName: otherUser.name,
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildGlobalChatTab() {
    return Column(
      children: [
        Expanded(
          child: _globalMessages.isEmpty
              ? const Center(
                  child: Text('No messages in the global chat yet'),
                )
              : ListView.builder(
                  reverse: true,
                  itemCount: _globalMessages.length,
                  itemBuilder: (context, index) {
                    final message = _globalMessages[index];
                    return _buildGlobalChatMessage(message);
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                backgroundColor: AppColors.tealBlue,
                child: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white),
                  onPressed: () {
                    // Send message to global chat
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConnectionsTab() {
    return Column(
      children: [
        if (_connectionRequests.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.softMint.withOpacity(0.2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Connection Requests',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepGray,
                  ),
                ),
                const SizedBox(height: 8),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _connectionRequests.length,
                  itemBuilder: (context, index) {
                    final request = _connectionRequests[index];
                    if (request.receiverId != '1' || request.status != 'pending') return const SizedBox.shrink();
                    
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(request.senderPhotoUrl),
                        ),
                        title: Text(request.senderName),
                        subtitle: Text(request.message),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.close, color: AppColors.coral),
                              onPressed: () {
                                // Reject connection request
                                setState(() {
                                  _connectionRequests.removeAt(index);
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.check, color: Colors.green),
                              onPressed: () {
                                // Accept connection request
                                setState(() {
                                  _connectionRequests[index].status = 'accepted';
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
        Expanded(
          child: ListView.builder(
            itemCount: _filteredUsers.length,
            itemBuilder: (context, index) {
              final user = _filteredUsers[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(user.photoUrl),
                ),
                title: Text(user.name),
                subtitle: Text(
                  user.role == UserRole.student
                      ? 'Student'
                      : user.role == UserRole.university
                          ? 'University'
                          : 'Employer',
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    // Check if already connected
                    final isConnected = _connectionRequests.any(
                      (request) =>
                          (request.senderId == '1' && request.receiverId == user.id) ||
                          (request.receiverId == '1' && request.senderId == user.id),
                    );

                    if (isConnected) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatScreen(
                            conversationId: '1-${user.id}',
                            receiverId: user.id,
                            receiverName: user.name,
                          ),
                        ),
                      );
                    } else {
                      _showSendConnectionDialog(user);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tealBlue,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: Text(
                    _connectionRequests.any(
                      (request) =>
                          (request.senderId == '1' && request.receiverId == user.id) ||
                          (request.receiverId == '1' && request.senderId == user.id),
                    )
                        ? 'Message'
                        : 'Connect',
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildChatListItem(String name, String photoUrl, String lastMessage, DateTime timestamp, bool isRead, VoidCallback onTap) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(photoUrl),
      ),
      title: Text(
        name,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      subtitle: Text(
        lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: isRead ? Colors.grey : AppColors.deepGray,
          fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            timestamp.timeAgo(),
            style: TextStyle(
              fontSize: 12,
              color: isRead ? Colors.grey : AppColors.tealBlue,
            ),
          ),
          const SizedBox(height: 4),
          if (!isRead)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.tealBlue,
              ),
            ),
        ],
      ),
      onTap: onTap,
    );
  }

  Widget _buildGlobalChatMessage(ChatMessage message) {
    final isCurrentUser = message.senderId == '1';
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isCurrentUser) ...[
            CircleAvatar(
              backgroundImage: NetworkImage(message.senderPhotoUrl),
              radius: 16,
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                if (!isCurrentUser)
                  Text(
                    message.senderName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isCurrentUser ? AppColors.tealBlue : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    message.message,
                    style: TextStyle(
                      color: isCurrentUser ? Colors.white : AppColors.deepGray,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message.timestamp.timeAgo(),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          if (isCurrentUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundImage: NetworkImage(message.senderPhotoUrl),
              radius: 16,
            ),
          ],
        ],
      ),
    );
  }

  void _showAddConnectionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Find Connections'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Search by name or email',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              if (_searchQuery.isNotEmpty)
                SizedBox(
                  height: 200,
                  child: ListView.builder(
                    itemCount: _filteredUsers.length,
                    itemBuilder: (context, index) {
                      final user = _filteredUsers[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(user.photoUrl),
                        ),
                        title: Text(user.name),
                        subtitle: Text(user.email),
                        trailing: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _showSendConnectionDialog(user);
                          },
                          child: const Text('Connect'),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showSendConnectionDialog(User user) {
    final messageController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Connect with ${user.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(user.photoUrl),
                  radius: 20,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        user.role == UserRole.student
                            ? 'Student'
                            : user.role == UserRole.university
                                ? 'University'
                                : 'Employer',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: messageController,
              decoration: const InputDecoration(
                labelText: 'Add a message',
                alignLabelWithHint: true,
                hintText: 'Hi, I\'d like to connect with you...',
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _connectionRequests.add(
                  ConnectionRequest(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    senderId: '1',
                    senderName: 'John Smith',
                    senderPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
                    receiverId: user.id,
                    receiverName: user.name,
                    receiverPhotoUrl: user.photoUrl,
                    message: messageController.text.isEmpty
                        ? 'Hi, I\'d like to connect with you.'
                        : messageController.text,
                    sentAt: DateTime.now(),
                    status: 'pending',
                  ),
                );
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Connection request sent to ${user.name}'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Send Request'),
          ),
        ],
      ),
    );
  }
}
