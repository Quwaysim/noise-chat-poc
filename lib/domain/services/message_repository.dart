import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:noise_chat/domain/models/message.dart';

/// Here, we call rust functions and do transformations if needed

abstract class MessageRepository {
  Future<List<Message>> getMessages();
  Future<Message> sendMessage(String text);
}

class FakeMessageRepository implements MessageRepository {
  final List<Message> _messages = [
    Message(
      id: '1',
      text: 'Hello! This is a demo of the new architecture.',
      isMe: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    Message(
      id: '2',
      text: 'We are testing the Controller layer.',
      isMe: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
    ),
  ];

  @override
  Future<List<Message>> getMessages() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    return List.from(_messages);
  }

  @override
  Future<Message> sendMessage(String text) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    final newMessage = Message(
      id: DateTime.now().toString(),
      text: text,
      isMe: true,
      timestamp: DateTime.now(),
    );
    _messages.add(newMessage);
    return newMessage;
  }
}

final messageRepositoryProvider = Provider<MessageRepository>((ref) {
  return FakeMessageRepository();
});
