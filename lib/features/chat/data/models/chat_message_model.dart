import '../../domain/entities/chat_message.dart';

class ChatMessageModel extends ChatMessage {
  const ChatMessageModel({
    required super.id,
    required super.senderId,
    super.receiverId,
    required super.text,
    required super.createdAt,
    super.isMe,
  });

  factory ChatMessageModel.fromJson(
    Map<String, dynamic> json,
    String currentUserId,
  ) {
    return ChatMessageModel(
      id: json['id']?.toString() ?? '',
      senderId: json['sender_id']?.toString() ?? '',
      receiverId: json['receiver_id']?.toString(),
      text: json['text']?.toString() ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      isMe: json['sender_id']?.toString() == currentUserId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sender_id': senderId,
      if (receiverId != null) 'receiver_id': receiverId,
      'text': text,
    };
  }
}
