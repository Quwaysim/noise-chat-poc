import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/models/message.dart';

class ChatState {
  final AsyncValue<List<Message>> messages;
  final bool isSending;

  const ChatState({required this.messages, this.isSending = false});

  ChatState copyWith({AsyncValue<List<Message>>? messages, bool? isSending}) {
    return ChatState(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
    );
  }
}
