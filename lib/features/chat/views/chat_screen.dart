import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/chat_model.dart';
import '../../../models/user_model.dart';
import '../../../services/mock_data_service.dart';
import '../../../utils/extensions.dart';

class ChatScreen extends StatefulWidget {
  final String conversationId;
  final String receiverId;
  final String receiverName;

  const ChatScreen({
    super.key,
    required this.conversationId,
    required this.receiverId,
    required this.receiverName,
  });

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> _allMessages = MockDataService.getChatMessages();
  final List<User> _users = MockDataService.getUsers();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _showEmojiPicker = false;
  User? _receiver;

  @override
  void initState() {
    super.initState();
    _loadReceiverInfo();
  }

  void _loadReceiverInfo() {
    _receiver = _users.firstWhere(
      (user) => user.id == widget.receiverId,
      orElse: () => User(
        id: widget.receiverId,
        name: widget.receiverName,
        email: '',
        photoUrl: '',
        role: UserRole.student,
      ),
    );
  }

  List<ChatMessage> get _conversationMessages {
    if (widget.receiverId == '0') {
      // Global chat
      return _allMessages.where((msg) => msg.receiverId == '0').toList();
    } else {
      // Direct messages
      return _allMessages.where((msg) {
        return (msg.senderId == '1' && msg.receiverId == widget.receiverId) ||
            (msg.senderId == widget.receiverId && msg.receiverId == '1');
      }).toList();
    }
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _allMessages.add(
        ChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          senderId: '1',
          senderName: 'John Smith',
          senderPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
          receiverId: widget.receiverId,
          message: _messageController.text,
          timestamp: DateTime.now(),
          isRead: false,
        ),
      );
      _messageController.clear();
    });

    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sortedMessages = List<ChatMessage>.from(_conversationMessages)
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(_receiver?.photoUrl ?? ''),
              radius: 16,
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.receiverId == '0' ? 'Global Chat' : widget.receiverName,
                  style: const TextStyle(fontSize: 16),
                ),
                if (widget.receiverId != '0')
                  Text(
                    _receiver?.email ?? '',
                    style: const TextStyle(fontSize: 12, color: Colors.white70),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: _showChatOptions,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: sortedMessages.isEmpty
                ? _buildEmptyChat()
                : ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    itemCount: sortedMessages.length,
                    itemBuilder: (context, index) {
                      return _buildMessageItem(sortedMessages[index]);
                    },
                  ),
          ),
          _buildMessageInput(),
          if (_showEmojiPicker) _buildEmojiPicker(),
        ],
      ),
    );
  }

  Widget _buildEmptyChat() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(_receiver?.photoUrl ?? ''),
            radius: 40,
          ),
          const SizedBox(height: 16),
          Text(
            widget.receiverId == '0'
                ? 'Welcome to the Global Chat!'
                : 'Start a conversation with ${widget.receiverName}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.receiverId == '0'
                ? 'Connect with students, universities, and employers'
                : 'Send a message to get started',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.deepGray.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageItem(ChatMessage message) {
    final isCurrentUser = message.senderId == '1';
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: isCurrentUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isCurrentUser) ...[
            CircleAvatar(
              backgroundImage: NetworkImage(message.senderPhotoUrl),
              radius: 16,
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: GestureDetector(
              onLongPress: () => _showMessageOptions(message),
              child: Column(
                crossAxisAlignment: isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  if (widget.receiverId == '0' && !isCurrentUser)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
child: Text(
                        message.senderName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Colors.grey,
                        ),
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
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        message.timestamp.timeAgo(),
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      if (isCurrentUser) ...[
                        const SizedBox(width: 4),
                        Icon(
                          message.isRead ? Icons.done_all : Icons.done,
                          size: 12,
                          color: message.isRead ? Colors.blue : Colors.grey,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isCurrentUser) ...[
            const SizedBox(width: 8),
            const CircleAvatar(
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
              radius: 16,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              _showEmojiPicker ? Icons.keyboard : Icons.emoji_emotions,
              color: AppColors.tealBlue,
            ),
            onPressed: () {
              setState(() {
                _showEmojiPicker = !_showEmojiPicker;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.attach_file, color: AppColors.tealBlue),
            onPressed: () {
              // Show attachment options
              _showAttachmentOptions();
            },
          ),
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Type a message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
              minLines: 1,
              maxLines: 5,
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: AppColors.tealBlue,
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmojiPicker() {
    // In a real app, you would use an emoji picker package
    // Here we'll create a simple grid of common emojis
    List<String> emojis = [
      '😀', '😃', '😄', '😁', '😆', '😅', '😂', '🤣',
      '❤️', '🧡', '💛', '💚', '💙', '💜', '🖤', '🤍',
      '👍', '👎', '👏', '🙌', '🤝', '🙏', '🤔', '🤨',
      '😊', '😇', '🥰', '😍', '😘', '😋', '😜', '😎',
    ];

    return Container(
      height: 200,
      color: Colors.white,
      child: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 8,
        ),
        itemCount: emojis.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              setState(() {
                _messageController.text += emojis[index];
              });
            },
            child: Center(
              child: Text(
                emojis[index],
                style: const TextStyle(fontSize: 24),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showMessageOptions(ChatMessage message) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.copy),
                title: const Text('Copy'),
                onTap: () {
                  Navigator.pop(context);
                  // Copy message to clipboard
                },
              ),
              if (message.senderId == '1') ...[
                ListTile(
                  leading: const Icon(Icons.edit),
                  title: const Text('Edit'),
                  onTap: () {
                    Navigator.pop(context);
                    // Allow editing the message
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete, color: AppColors.coral),
                  title: const Text('Delete', style: TextStyle(color: AppColors.coral)),
                  onTap: () {
                    Navigator.pop(context);
                    // Show delete confirmation
                    _showDeleteConfirmation(message);
                  },
                ),
              ],
              ListTile(
                leading: const Icon(Icons.reply),
                title: const Text('Reply'),
                onTap: () {
                  Navigator.pop(context);
                  // Show reply UI
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(ChatMessage message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Message'),
        content: const Text('Are you sure you want to delete this message?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _allMessages.remove(message);
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.coral,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Share Content',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepGray,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildAttachmentOption(Icons.photo, 'Gallery', Colors.green),
                    _buildAttachmentOption(Icons.camera_alt, 'Camera', Colors.blue),
                    _buildAttachmentOption(Icons.insert_drive_file, 'Document', Colors.orange),
                    _buildAttachmentOption(Icons.location_on, 'Location', Colors.red),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildAttachmentOption(Icons.person, 'Contact', Colors.purple),
                    _buildAttachmentOption(Icons.poll, 'Poll', Colors.teal),
                    _buildAttachmentOption(Icons.link, 'Link', Colors.indigo),
                    _buildAttachmentOption(Icons.more_horiz, 'More', Colors.grey),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAttachmentOption(IconData icon, String label, Color color) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        // Handle attachment option
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$label feature coming soon!'),
          ),
        );
      },
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.deepGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showChatOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.search),
                title: const Text('Search in Conversation'),
                onTap: () {
                  Navigator.pop(context);
                  // Show search UI
                },
              ),
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Mute Notifications'),
                onTap: () {
                  Navigator.pop(context);
                  // Mute notifications
                },
              ),
              if (widget.receiverId != '0') ...[
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('View Profile'),
                  onTap: () {
                    Navigator.pop(context);
                    // Show user profile
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.block, color: AppColors.coral),
                  title: const Text('Block User', style: TextStyle(color: AppColors.coral)),
                  onTap: () {
                    Navigator.pop(context);
                    // Show block confirmation
                  },
                ),
              ],
              ListTile(
                leading: const Icon(Icons.delete_sweep),
                title: const Text('Clear Chat'),
                onTap: () {
                  Navigator.pop(context);
                  // Show clear chat confirmation
                },
              ),
            ],
          ),
        );
      },
    );
  }
}