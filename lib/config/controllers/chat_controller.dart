import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/chat_provider.dart';
import 'package:noise_chat/domain/services/message_repository.dart';

class ChatController {
  final Ref _ref;

  ChatController(this._ref);

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final notifier = _ref.read(chatProvider.notifier);
    final repository = _ref.read(messageRepositoryProvider);

    notifier.setSending(true);

    try {
      // Logic: Call repository to send message
      final newMessage = await repository.sendMessage(text);

      // Logic: Update state via notifier
      notifier.addMessage(newMessage);
    } catch (e) {
      // Handle error (could show toast, etc.)
      print('Error sending message: $e');
    } finally {
      notifier.setSending(false);
    }
  }
}

final chatControllerProvider = Provider<ChatController>((ref) {
  return ChatController(ref);
});
