class ChatMessage {
  String id;
  String senderId;
  String senderName;
  String senderPhotoUrl;
  String receiverId;
  String message;
  DateTime timestamp;
  bool isRead;
  List<String> reactions;
  String messageType; // text, image, file
  String fileUrl;
  String fileName;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderPhotoUrl,
    required this.receiverId,
    required this.message,
    required this.timestamp,
    this.isRead = false,
    this.reactions = const [],
    this.messageType = 'text',
    this.fileUrl = '',
    this.fileName = '',
  });
}

class ChatConversation {
  String id;
  List<String> participants;
  String lastMessage;
  DateTime lastMessageTime;
  bool isGroup;
  String groupName;
  String groupPhotoUrl;
  Map<String, int> unreadCount;

  ChatConversation({
    required this.id,
    required this.participants,
    this.lastMessage = '',
    required this.lastMessageTime,
    this.isGroup = false,
    this.groupName = '',
    this.groupPhotoUrl = '',
    this.unreadCount = const {},
  });
}

class ConnectionRequest {
  String id;
  String senderId;
  String senderName;
  String senderPhotoUrl;
  String receiverId;
  String receiverName;
  String receiverPhotoUrl;
  String message;
  DateTime sentAt;
  String status; // pending, accepted, rejected

  ConnectionRequest({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderPhotoUrl,
    required this.receiverId,
    required this.receiverName,
    required this.receiverPhotoUrl,
    this.message = '',
    required this.sentAt,
    this.status = 'pending',
  });
}
