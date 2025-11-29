import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:noise_chat/domain/models/message.dart';
import 'package:noise_chat/domain/services/message_repository.dart';
import 'package:noise_chat/config/chat/states/chat_state.dart';

class ChatNotifier extends Notifier<ChatState> {
  late final MessageRepository _repository;

  @override
  ChatState build() {
    _repository = ref.watch(messageRepositoryProvider);
    // Load messages initially
    Future.microtask(() => loadMessages());
    return const ChatState(messages: AsyncValue.loading());
  }

  Future<void> loadMessages() async {
    try {
      state = state.copyWith(messages: const AsyncValue.loading());
      final messages = await _repository.getMessages();
      state = state.copyWith(messages: AsyncValue.data(messages));
    } catch (e, st) {
      state = state.copyWith(messages: AsyncValue.error(e, st));
    }
  }

  void addMessage(Message message) {
    state.messages.whenData((messages) {
      state = state.copyWith(messages: AsyncValue.data([...messages, message]));
    });
  }

  void setSending(bool isSending) {
    state = state.copyWith(isSending: isSending);
  }
}

final chatProvider = NotifierProvider<ChatNotifier, ChatState>(() {
  return ChatNotifier();
});
