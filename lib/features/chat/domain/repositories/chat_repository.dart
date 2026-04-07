import 'package:dartz/dartz.dart';
import '../../domain/entities/chat_message.dart';
import '../../../../core/error/failures.dart';

abstract class ChatRepository {
  Stream<Either<Failure, List<ChatMessage>>> getMessages();
  Future<Either<Failure, void>> sendMessage(String text);
}
