import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/chat_repository.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _chatRepository;
  StreamSubscription? _messagesSubscription;

  ChatCubit({required ChatRepository chatRepository})
      : _chatRepository = chatRepository,
        super(ChatInitial());

  Future<void> loadMessages() async {
    emit(ChatLoading());

    try {
      _messagesSubscription?.cancel();
      _messagesSubscription = _chatRepository.getMessages().listen(
        (result) {
          result.fold(
            (failure) => emit(ChatError(failure.message)),
            (messages) => emit(ChatLoaded(messages)),
          );
        },
        onError: (error) {
          emit(ChatError('Error: $error'));
        },
      );
    } catch (e) {
      emit(ChatError('Error loading messages: $e'));
    }
  }

  Future<void> sendMessage(String text) async {
    try {
      final result = await _chatRepository.sendMessage(text);
      result.fold(
        (failure) => emit(ChatError(failure.message)),
        (_) => null, // Success is handled by the subscription
      );
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }
}
