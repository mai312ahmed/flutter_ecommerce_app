import 'package:equatable/equatable.dart';

class ChatMessage extends Equatable {
  final String id;
  final String senderId;
  final String? receiverId;
  final String text;
  final DateTime createdAt;
  final bool isMe;

  const ChatMessage({
    required this.id,
    required this.senderId,
    this.receiverId,
    required this.text,
    required this.createdAt,
    this.isMe = false,
  });

  @override
  List<Object?> get props => [id, senderId, receiverId, text, createdAt, isMe];

  ChatMessage copyWith({bool? isMe}) {
    return ChatMessage(
      id: id,
      senderId: senderId,
      receiverId: receiverId,
      text: text,
      createdAt: createdAt,
      isMe: isMe ?? this.isMe,
    );
  }
}
