import '../../domain/entities/chat_message.dart';

abstract class ChatRemoteDataSource {
  Stream<List<ChatMessage>> getMessages();
  Future<void> sendMessage(String text);
}
